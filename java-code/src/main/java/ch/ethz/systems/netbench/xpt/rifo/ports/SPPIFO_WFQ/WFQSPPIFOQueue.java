package ch.ethz.systems.netbench.xpt.rifo.ports.SPPIFO_WFQ;

import ch.ethz.systems.netbench.core.network.Packet;
import ch.ethz.systems.netbench.xpt.tcpbase.FullExtTcpPacket;
import ch.ethz.systems.netbench.xpt.tcpbase.PriorityHeader;

import java.util.Collection;
import java.util.Iterator;
import java.util.Queue;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.locks.ReentrantLock;

// Particular implementation of SPPIFO where ranks are specified following STFQ
public class WFQSPPIFOQueue implements Queue {

    private final ArrayList<ArrayBlockingQueue> queueList;
    private final Map<Integer, Long> queueBounds;
    private ReentrantLock reentrantLock;

    // STFQ Attributes
    private final Map<Long, Long> last_finishTime;
    private long round;

    public WFQSPPIFOQueue(long numQueues, long perQueueCapacity){
        this.queueList = new ArrayList<ArrayBlockingQueue>((int)numQueues);
        this.reentrantLock = new ReentrantLock();
        this.queueBounds = new HashMap<Integer, Long>();
        ArrayBlockingQueue<Packet> fifo;
        for (int i=0; i<numQueues; i++){
            fifo = new ArrayBlockingQueue<Packet>((int)perQueueCapacity);
            queueList.add(fifo);
            queueBounds.put(i, 0L);
        }

        // STFQ Attributes
        this.last_finishTime = new HashMap<Long, Long>();
        this.round = 0;
    }

    // Rank computation following STFQ as proposed in the PIFO paper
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

    public void setbackFinishTime(Packet p, long startTime){
        
        last_finishTime.put(p.getFlowId(), startTime);
    }

    // Round is the virtual start time of the last dequeued packet across all flows
    public void updateRound(Packet p){
        FullExtTcpPacket packet = (FullExtTcpPacket)p;
        this.round = packet.getPriority();
    }

    // Packet dropped and null returned if selected queue exceeds its size
    @Override
    public boolean offer(Object o) {

        // Rank computation
        Packet packet = (Packet) o;
        long rank = this.computeRank((Packet)o);

        PriorityHeader header = (PriorityHeader) packet;
        header.setPriority((long)rank); // This makes no effect since each switch recomputes the ranks

        this.reentrantLock.lock();
        boolean returnValue = false;
        try {
            long currentQueueBound;
            for (int q=queueList.size()-1; q>=0; q--){
                currentQueueBound = queueBounds.get(q);
                if ((currentQueueBound <= rank) || q==0) {
                    boolean result = queueList.get(q).offer(o);
                    if (!result){
                        // System.out.println("SPPIFO: Packet with rank " + rank + " has been dropped from queue " + q + ".");
                        returnValue = false;
                        last_finishTime.put(packet.getFlowId(), last_finishTime.get(packet.getFlowId()) - (long)((double)packet.getSizeBit()/8));
                        // setbackFinishTime((Packet)o, rank);
                        break;
                    } else {
                        // Try to set finish time only for packets enqueued
                        // System.out.println("SPPIFO: Packet with rank " + rank + " enqueued in queue " + q + ".");
                        queueBounds.put(q, rank);
                        long cost = currentQueueBound - rank;
                        if (cost > 0){
                            // System.out.println("SPPIFO: Blocking occurred with cost = " + cost + ". Reacting to blocking...");
                            for (int w=queueList.size()-1; w>q; w--){
                                currentQueueBound = queueBounds.get(w);
                                queueBounds.put(w, currentQueueBound-cost); // Update queue bounds
                            }
                        }
                        returnValue = true;
                        break;
                    }
                }
            }
        } catch (Exception e){
            System.out.println(e.getMessage());
        } finally {
            this.reentrantLock.unlock();
            // return returnValue;
        }
        return returnValue;     // Moved from finally
    }

    @Override
    public int size() {
        int size = 0;
        for (int q=0; q<queueList.size(); q++){
            size = size + queueList.get(q).size();
        }
        return size;
    }

    @Override
    public boolean isEmpty() {
        boolean empty = true;
        for (int q=0; q<queueList.size(); q++){
            if(!queueList.get(q).isEmpty()){
                empty = false;
            }
        }
        return empty;
    }

    @Override
    public boolean contains(Object o) {
        return false;
    }

    @Override
    public Iterator iterator() {
        return null;
    }

    @Override
    public Object[] toArray() {
        return new Object[0];
    }

    @Override
    public Object[] toArray(Object[] objects) {
        return new Object[0];
    }

    @Override
    public boolean add(Object o) {
        return false;
    }

    @Override
    public boolean remove(Object o) {
        return false;
    }

    @Override
    public boolean addAll(Collection collection) {
        return false;
    }

    @Override
    public void clear() {

    }

    @Override
    public boolean retainAll(Collection collection) {
        return false;
    }

    @Override
    public boolean removeAll(Collection collection) {
        return false;
    }

    @Override
    public boolean containsAll(Collection collection) {
        return false;
    }

    @Override
    public Object remove() {
        return null;
    }

    @Override
    public Object poll() {
        this.reentrantLock.lock();
        try {
            Packet p;
            for (int q=0; q<queueList.size(); q++){
                p = (Packet) queueList.get(q).poll();
                if (p != null){

                    // Update round number
                    this.updateRound(p);

                    return p;
                }
            }
            return null;
        } catch (Exception e){
            return null;
        } finally {
            this.reentrantLock.unlock();
        }
    }



    @Override
    public Object element() {
        return null;
    }

    @Override
    public Object peek() {
        return null;
    }
}
