package ch.ethz.systems.netbench.xpt.rifo.ports.SIFTER;

import java.util.*;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.PriorityBlockingQueue;
import java.util.concurrent.locks.ReentrantLock;

import ch.ethz.systems.netbench.core.Simulator;
import ch.ethz.systems.netbench.core.log.SimulationLogger;
import ch.ethz.systems.netbench.core.network.*;
import ch.ethz.systems.netbench.xpt.tcpbase.FullExtTcpPacket;

public class SIFTERQueue implements Queue {

    private final ArrayList<ArrayBlockingQueue<Packet>> fifoList;
    private final PriorityBlockingQueue<Packet> pifo;
    
    private final long numFifos;
    private final long fifoSize;
    private final long pifoSize;
    private final long binSize;
    private final double threshold;

    private int ownId;

    private final ReentrantLock reentrantLock;
    private long sentinel;


    public SIFTERQueue(NetworkDevice ownNetworkDevice, long numFifos, long fifoSize, long pifoSize, long binSize, double threshold) {
        this.pifo = new PriorityBlockingQueue<Packet>();

        this.numFifos = numFifos;
        this.fifoSize = fifoSize;
        this.pifoSize = pifoSize;
        this.binSize = binSize;
        this.threshold = threshold;

        this.reentrantLock = new ReentrantLock();

        this.ownId = ownNetworkDevice.getIdentifier();

        this.fifoList = new ArrayList<ArrayBlockingQueue<Packet>>((int)this.numFifos);
        ArrayBlockingQueue<Packet> fifo;
        for (int i=0; i<this.numFifos; ++i) {
            fifo = new ArrayBlockingQueue<Packet>((int)this.fifoSize);
            fifoList.add(i, fifo);
        }

        this.sentinel = Long.MAX_VALUE;
    }

    // TODO: Copied from old
    public Packet offerPacket(Packet o) {
        this.reentrantLock.lock();
        try {
            FullExtTcpPacket packet = (FullExtTcpPacket) o;
            long rank = packet.getPriority();

            long enqueueTime = Simulator.getEnqueueCounter();
            packet.setEnqueueTime(enqueueTime);
            Simulator.setEnqueueCounter(enqueueTime + 1);

            boolean success = false;
            Packet dropped_packet;

            if (rank < this.sentinel) {
                success = this.pifo.offer(packet);

                Packet[] contentPIFO = this.pifo.toArray(new Packet[0]);
                Arrays.sort(contentPIFO);
        
                if (this.pifo.size() > this.pifoSize) {
                    dropped_packet = contentPIFO[pifo.size() - 1];
                    pifo.remove(dropped_packet);

                    rank = ((FullExtTcpPacket) dropped_packet).getPriority();
                    long bucket = rank / this.binSize;
                    if (bucket >= this.numFifos) {
                         bucket = this.numFifos - 1;
                    }
                    success = fifoList.get((int)bucket).offer(dropped_packet);

                    FullExtTcpPacket sentinelPacket = (FullExtTcpPacket) contentPIFO[pifo.size() - 2];
                    rank = sentinelPacket.getPriority();
                    this.sentinel = rank;

                    if (!success) {
                        return dropped_packet;
                    } else {
                        return null;
                    }
                } else {
                    FullExtTcpPacket sentinelPacket = (FullExtTcpPacket) contentPIFO[pifo.size() - 1];
                    rank = sentinelPacket.getPriority();
                    this.sentinel = rank;

                    return null;
                }
            } else {
                long bucket = rank / this.binSize;
                if (bucket >= this.numFifos) {
                    bucket = this.numFifos - 1;
                }
                success = fifoList.get((int)bucket).offer(packet);

                if (!success) {
                    return packet;
                } else {
                    return null;
                }
            }
        } catch (Exception e) {
            System.out.println("here-->" + e.getMessage());
        } finally {
            this.reentrantLock.unlock();
        }
        return null;
    }

    @Override
    public boolean offer(Object o) {
        return false;
    }

    // int getFifoNumPackets() {
    //     int size = 0;
    //     for (int q=0; q<fifoList.size(); ++q) {
    //         size += fifoList.get(q).size();
    //     }
    //     return size;
    // }

    // // Move packets from FiFo to PIFO
    // void handleShifting() {
    //     while (pifo.size() < (int)(threshold*pifoSize) && getFifoNumPackets() != 0) {
    //         for (int q=0; q<numFifos; ++q) {
    //             if (fifoList.get(q).size() > 0) {
    //                 Packet[] linearFifo = fifoList.get(q).toArray(new Packet[0]);
    //                 Arrays.sort(linearFifo);

    //                 // this.sentinel = 
    //             }
    //         }
    //     }
    // }

    // // TODO:
    // @Override 
    // public Object poll() {
    //     this.reentrantLock.lock();
    //     try {
    //         handleShifting();
    //         Packet packet = pifo.poll();
    //         return packet;
    //     } finally {
    //         this.reentrantLock.unlock();
    //     }
    // }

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
                        pushed = contentPIFO[this.pifo.size()-1];
                        this.pifo.remove(pushed);
                        this.fifoList.get(q).offer(pushed);
                        this.sentinel = ((FullExtTcpPacket) pushed).getPriority();
                    }
                }
            }
            packet = (Packet) this.pifo.poll();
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
