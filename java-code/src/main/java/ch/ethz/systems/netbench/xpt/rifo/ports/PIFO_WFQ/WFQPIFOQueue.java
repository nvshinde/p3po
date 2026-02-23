package ch.ethz.systems.netbench.xpt.rifo.ports.PIFO_WFQ;

import ch.ethz.systems.netbench.core.network.Packet;
import ch.ethz.systems.netbench.xpt.tcpbase.FullExtTcpPacket;
import ch.ethz.systems.netbench.xpt.tcpbase.PriorityHeader;

import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import java.util.Queue;
import java.util.concurrent.PriorityBlockingQueue;
import java.util.concurrent.locks.ReentrantLock;
import java.util.concurrent.locks.Lock;


public class WFQPIFOQueue extends PriorityBlockingQueue implements Queue {

    private final long maxItems;
    private Lock reentrantLock;
    private int ownId;
    private int targetId;

    /*STFQ Attributes*/
    private final Map<Long, Long> last_finishTime;
    private long round;

    public WFQPIFOQueue(long maxItems, int targetId, int ownId){
        this.ownId = ownId;
        this.targetId = targetId;

        this.maxItems = maxItems;
        this.reentrantLock = new ReentrantLock();

        /*STFQ Attributes*/
        this.last_finishTime = new HashMap<Long, Long>();
        this.round = 0;
    }

    /*Rank computation following STFQ as proposed in the PIFO paper*/
    public long computeRank(Packet p){
        long startTime = this.round;
        if(last_finishTime.containsKey(p.getFlowId())){
            if(last_finishTime.get(p.getFlowId()) > round){
                startTime = last_finishTime.get(p.getFlowId());
            }
        }
        
        long flowWeight = 8;
        long finishingTime_update = startTime + (long)((double)p.getSizeBit()/flowWeight);
        last_finishTime.put(p.getFlowId(), finishingTime_update);
        return startTime;
    }

    /*Round is the virtual start time of the last dequeued packet across all flows*/
    public void updateRound(Packet p){
        PriorityHeader header = (PriorityHeader) p;
        long rank = header.getPriority();
        this.round = rank;
    }

    public Packet offerPacket(Object o, int ownID) {

        this.reentrantLock.lock();

        /*Rank computation*/
        FullExtTcpPacket packet = (FullExtTcpPacket) o;
        long rank = this.computeRank(packet);

        PriorityHeader header = (PriorityHeader) packet;
        header.setPriority((long)rank); // This makes no effect since each switch recomputes the ranks

        boolean success = true;
        try {
            /* As the original PBQ is has no limited size, the packet is always inserted */
            success = super.offer(packet); /* This method will always return true */

            /* We control the size by removing the extra packet */
            if (this.size()>maxItems-1){
                Object[] contentPIFO = this.toArray();
                Arrays.sort(contentPIFO);
                packet = (FullExtTcpPacket) contentPIFO[this.size()-1];
                last_finishTime.put(packet.getFlowId(), last_finishTime.get(packet.getFlowId()) - (long)((double)packet.getSizeBit()/8));
                this.remove(packet);
                return packet;
            }

            // add comparisons
            Object[] linearPifo = super.toArray();
            Arrays.sort(linearPifo);

            long count = 0;
            for (Object tmp : linearPifo) {
                count += 1L;
                if (o == tmp) {
                    break;
                }
            }
            ((Packet)o).addComparisons(this.size() - count);

            return null;
        } finally {
            this.reentrantLock.unlock();
        }
    }

    @Override
    public Object poll() {
        this.reentrantLock.lock();
        try {
            Packet packet = (Packet) super.poll(); // As the super queue is unbounded, this method will always return true

            // Update round number
            this.updateRound(packet);
            return packet;
        } catch (Exception e){
            return null;
        } finally {
            this.reentrantLock.unlock();
        }
    }

    @Override
    public int size() {
        return super.size();
    }

    @Override
    public boolean isEmpty() {
        return super.isEmpty();
    }

}
