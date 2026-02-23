package ch.ethz.systems.netbench.xpt.rifo.ports.SIFTER_WFQ;

import java.util.*;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.PriorityBlockingQueue;
import java.util.concurrent.locks.ReentrantLock;

import ch.ethz.systems.netbench.core.log.SimulationLogger;
import ch.ethz.systems.netbench.core.network.*;
import ch.ethz.systems.netbench.xpt.tcpbase.FullExtTcpPacket;
import ch.ethz.systems.netbench.xpt.tcpbase.PriorityHeader;

public class WFQSIFTERQueue implements Queue {

    private final ArrayList<ArrayBlockingQueue<Packet>> fifoList;
    private final PriorityBlockingQueue<Packet> pifo;
    
    private final int numFifos;
    private final int fifoSize;
    private final int pifoSize;
    private final long binSize;
    private final double threshold;

    private int ownId;

    private final ReentrantLock reentrantLock;
    private long sentinel;

    private final Map<Long, Long> last_finishTime;
    private long round;


    public WFQSIFTERQueue(NetworkDevice ownNetworkDevice, int numFifos, int fifoSize, int pifoSize, int binSize, double threshold) {
        this.pifo = new PriorityBlockingQueue<Packet>();

        this.numFifos = numFifos;
        this.fifoSize = fifoSize;
        this.pifoSize = pifoSize;
        this.binSize = binSize;
        this.threshold = threshold;

        this.reentrantLock = new ReentrantLock();

        this.ownId = ownNetworkDevice.getIdentifier();

        this.fifoList = new ArrayList<ArrayBlockingQueue<Packet>>(this.numFifos);
        ArrayBlockingQueue<Packet> fifo;
        for (int i=0; i<this.numFifos; ++i) {
            fifo = new ArrayBlockingQueue<Packet>(this.fifoSize);
            fifoList.add(i, fifo);
        }

        this.sentinel = Long.MAX_VALUE;

        this.last_finishTime = new HashMap<Long, Long>();
        this.round = 0;
    }

    public long computeRank(Packet p) {
        long startTime = this.round;
        if(last_finishTime.containsKey(p.getFlowId())) {
            if (last_finishTime.get(p.getFlowId()) > round) {
                startTime = last_finishTime.get(p.getFlowId());
            }
        }

        long flowWeight = 8;
        long finishingTime_update = startTime + (long)((double)p.getSizeBit()/flowWeight);
        last_finishTime.put(p.getFlowId(), finishingTime_update);
        return startTime;
    }

    public void updateRound(Packet p) {
        PriorityHeader header = (PriorityHeader) p;
        long rank = header.getPriority();
        this.round = rank;
    }

    // TODO:
    public Packet offerPacket(Packet o) {
       this.reentrantLock.lock();
        try {

            FullExtTcpPacket packet = (FullExtTcpPacket) o;
            long rank = this.computeRank(packet);

            PriorityHeader header = (PriorityHeader) packet;
            header.setPriority(rank);

            boolean success = false;
            Packet dropped_packet;

            if (rank < this.sentinel) {
                // Insert in pifo
                success = this.pifo.offer(packet);
                
                Packet[] contentPIFO = this.pifo.toArray(new Packet[0]);
                Arrays.sort(contentPIFO);

                // if pifo overflows, dequeue the last and enqueue in fifo or drop
                if (this.pifo.size() > this.pifoSize) {

                    dropped_packet = contentPIFO[pifo.size() - 1];
                    pifo.remove(dropped_packet);

                    // enqueue the removed packet in one of the fifos
                    // tail drops
                    
                    rank = ((FullExtTcpPacket) dropped_packet).getPriority();
                    long bucket = rank / this.binSize;
                    if (bucket >= this.numFifos) bucket = this.numFifos - 1;
                    success = fifoList.get((int)bucket).offer(dropped_packet);
    

                    FullExtTcpPacket sentinelPacket = (FullExtTcpPacket) contentPIFO[pifo.size() - 2];

                    rank = (int) sentinelPacket.getPriority();
                    this.sentinel = rank;

                    if (!success) {
                        last_finishTime.put(dropped_packet.getFlowId(), last_finishTime.get(packet.getFlowId()) - (long)((double)dropped_packet.getSizeBit()/8));
                        return dropped_packet;
                    }
                    else return null;
                } else {
                    FullExtTcpPacket sentinelPacket = (FullExtTcpPacket) contentPIFO[pifo.size() - 1];
                    rank = sentinelPacket.getPriority();
                    this.sentinel = rank;

                    return null;
                }
            } else {
                // insert in fifo. Tail drop if fifo size full
                int bucket = (int)(rank / this.binSize);
                if (bucket >= this.numFifos) bucket = this.numFifos - 1;
                success = fifoList.get(bucket).offer(packet);

                if (!success) {
                    last_finishTime.put(packet.getFlowId(), last_finishTime.get(packet.getFlowId()) - (long)((double)packet.getSizeBit()/8));
                    return packet;
                }
                else return null;
            }
        } catch (Exception e) {
            System.out.println("here-->" + e.getMessage());
            // System.out.println(e.getMessage());
        } finally {
            this.reentrantLock.unlock();
        }
        return null;
    }


    @Override
    public boolean offer(Object o) {
        return false;
    }


    // TODO:
    @Override 
    public Object poll() {
        this.reentrantLock.lock();
        Packet packet = null;
        try {
            int q = -1;
            while ((this.pifo.size() < this.threshold*this.pifoSize) && (q < this.numFifos)) {
                q++;

                int i=q;
                for (; i<this.numFifos; ++i) {
                    if (fifoList.get(i).size() > 0) {
                        q = i;
                        break;
                    }
                }

                if (i == this.numFifos) {
                    break;
                }

                Packet[] contentFIFO = fifoList.get(q).toArray(new Packet[0]);
                Arrays.sort(contentFIFO);

                this.sentinel = ((FullExtTcpPacket) contentFIFO[contentFIFO.length - 1]).getPriority();
                for (int j=0; j<contentFIFO.length; ++j) {
                    Packet pulled = fifoList.get(q).poll();
                    this.pifo.offer(pulled);
                    if (this.pifo.size() > this.pifoSize) {
                        Packet pushed;
                        Packet[] contentPIFO = this.pifo.toArray(new Packet[0]);
                        Arrays.sort(contentPIFO);
                        pushed = contentPIFO[this.pifo.size() -1];
                        this.pifo.remove(pushed);
                        this.fifoList.get(q).offer(pushed);
                        this.sentinel = ((FullExtTcpPacket) pushed).getPriority();
                    }
                }
            }

            packet = (Packet) this.pifo.poll();
            this.updateRound(packet);
            return packet;
        } catch (Exception e) {
            SimulationLogger.logInfo("Port", "SIFTER(Empty queue)");
            return packet;
        } finally {
            this.reentrantLock.unlock();
        }
    }

    @Override
    public int size() {
        int size = 0;

        for (int q=0; q<fifoList.size(); ++q) {
            size += fifoList.get(q).size();
        }

        size += pifo.size();

        return size;
    }

    @Override
    public boolean isEmpty() {
        return (this.size() == 0);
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
    public void clear() {}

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
    public Object element() {
        return null;
    }

    @Override
    public Object peek() {
        return null;
    }
}
