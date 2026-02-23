package ch.ethz.systems.netbench.xpt.rifo.ports.P3PO_WFQ;

import ch.ethz.systems.netbench.core.Simulator;
import ch.ethz.systems.netbench.core.log.SimulationLogger;
import ch.ethz.systems.netbench.core.network.NetworkDevice;
import ch.ethz.systems.netbench.core.network.Packet;
import ch.ethz.systems.netbench.xpt.tcpbase.FullExtTcpPacket;
import ch.ethz.systems.netbench.xpt.tcpbase.PriorityHeader;

import java.io.FileWriter;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Queue;
import java.util.concurrent.PriorityBlockingQueue;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

public class WFQP3POQueue implements Queue {
    private final int numberQueues;
    private final ArrayList<PriorityBlockingQueue<Packet>> queueList;
    private final Map<Integer, Long> queueBounds;
    private final int perQueueCapacity;

    private double underutilization;
    private double overutilization;

    private int ownId;
    private Lock reentrantLock;

    private String logFileName = "";
    boolean logSwitchState = false;

    private final Map<Long, Long> last_finishTime;
    private long round;

    public WFQP3POQueue(NetworkDevice ownNetworkDevice, int numberQueues, int sizePerQueuePackets, double underutilization, double overutilization) {
        this.numberQueues = numberQueues;
        this.queueList = new ArrayList<PriorityBlockingQueue<Packet>>();
        this.queueBounds = new HashMap<Integer, Long>();
        this.perQueueCapacity = sizePerQueuePackets;

        this.underutilization = underutilization;
        this.overutilization = overutilization;
        this.ownId = ownNetworkDevice.getIdentifier();
        this.reentrantLock = new ReentrantLock();

        this.logFileName = "switches-log/sw_" + ownId + ".log";

        PriorityBlockingQueue<Packet> pifo = null;
        for (int i=0; i<this.numberQueues; ++i) {
            pifo = new PriorityBlockingQueue<Packet>();
            this.queueList.add(pifo);
            this.queueBounds.put(i, Long.MAX_VALUE);
        }

        this.last_finishTime = new HashMap<Long, Long>();
        this.round = 0;
    }

    public long computeRank(Packet p) {
        long startTime = round;
        if (last_finishTime.containsKey(p.getFlowId())) {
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
        if (p == null) {
            System.out.println(ownId);
        }
        PriorityHeader header = (PriorityHeader) p;
        long rank = header.getPriority();
        round = rank;
    }

    Packet handleOverflow(int insertedQ) {
        for (int q=insertedQ; q<numberQueues; ++q) {
            if (queueList.get(q).size() > perQueueCapacity) {
                Packet[] sortedPIFO = queueList.get(q).toArray(new Packet[0]);
                Arrays.sort(sortedPIFO);
                
                Packet lastPacket = sortedPIFO[queueList.get(q).size()-1];
                queueList.get(q).remove(lastPacket);

                // set bound to second last packet in the queue, since last packet is removed
                // this makes the second last packet, the last packet in the queue
                // -1 because, since we already removed, the size has reduced by 1.
                queueBounds.put(q, ((FullExtTcpPacket)(sortedPIFO[queueList.get(q).size()-1])).getPriority());
    
                if (q == numberQueues-1) {
                    // drop the last packet, update finish time
                    
                    long finishingTime_update = last_finishTime.get(lastPacket.getFlowId()) - (long)((double)lastPacket.getSizeBit()/8);
                    last_finishTime.put(lastPacket.getFlowId(), finishingTime_update);

                    return lastPacket;
                } else {
                    // push in the next queue
                    queueList.get(q+1).offer(lastPacket);

                    // the overflowed packet's comparisons need to be added as well
                    FullExtTcpPacket[] linearPifo = queueList.get(q+1).toArray(new FullExtTcpPacket[0]);
                    Arrays.sort(linearPifo);

                    long count = 0;
                    for (FullExtTcpPacket tmp : linearPifo) {
                        count += 1L;
                        if (lastPacket == tmp) {
                            break;
                        }
                    }
                    lastPacket.addComparisons(this.queueList.get(insertedQ).size() - count);
                }
            } else {
                break;
            }
        }

        return null;
    }

    // TODO: Add logging
    public Packet offerPacket(Object o) {
        reentrantLock.lock();

        if (logSwitchState) {
            try (FileWriter logWriter = new FileWriter(logFileName, true)) {
                logWriter.write(
                    "\nNow Offering----\n"
                );
            } catch (IOException e) {
                System.err.println(e);
            }
        }

        try {
            if (logSwitchState) {
                try (FileWriter logWriter = new FileWriter(logFileName, true)) {
                    logWriter.write("Before offering----\n");
                    logWriter.write("Size: " + size() + "\n");
                    for (int q=0; q<numberQueues; ++q) {
                        logWriter.write(q + ": " + queueList.get(q).size() + ", ");
                    }
                    logWriter.write("\n");
                } catch (IOException e) {
                    System.err.println(e);
                }
            }

            int insertedQ = -1;
            FullExtTcpPacket packet = (FullExtTcpPacket) o;
            long rank = computeRank(packet);

            PriorityHeader header = (PriorityHeader) packet;
            header.setPriority(rank);

            long enqueueTime = Simulator.getEnqueueCounter();
            packet.setEnqueueTime(enqueueTime);
            Simulator.setEnqueueCounter(enqueueTime+1);

            for (int q=0; q<numberQueues; ++q) {
                long bound = queueBounds.get(q);

                if ((rank < bound) || (q == numberQueues-1)) {
                    queueList.get(q).offer(packet);
                    insertedQ = q;

                    // comparisons
                    FullExtTcpPacket[] linearPifo = queueList.get(insertedQ).toArray(new FullExtTcpPacket[0]);
                    Arrays.sort(linearPifo);

                    long count = 0;
                    for (FullExtTcpPacket tmp : linearPifo) {
                        count += 1L;
                        if (packet == tmp) {
                            break;
                        }
                    }
                    packet.addComparisons(this.queueList.get(insertedQ).size() - count);

                    break;
                }
            }
            Packet droppedPacket = null;
            if (queueList.get(insertedQ).size() > perQueueCapacity) {
                droppedPacket = handleOverflow(insertedQ);
            }

            return droppedPacket;
        } finally {
            if (logSwitchState) {
                try (FileWriter logWriter = new FileWriter(logFileName, true)) {
                    logWriter.write("After offering----\n");
                    logWriter.write("Size: " + size() + "\n");
                    for (int q=0; q<numberQueues; ++q) {
                        logWriter.write(q + ": " + queueList.get(q).size() + ", ");
                    }
                    logWriter.write("\n");
                } catch (IOException e) {
                    System.err.println(e);
                }
            }
            this.reentrantLock.unlock();
        }
    }

    @Override
    public boolean offer(Object o) {
        return false;
    }

    void handleUnderflow() {
        while(size() > 0 && queueList.get(0).size() == 0) { 
            for (int q=0; q<numberQueues-1; ++q) {
                if (queueList.get(q).size() < (int)(underutilization*perQueueCapacity)) {
                    // pull packets from the next queue
                    while (queueList.get(q+1).size() != 0 && queueList.get(q).size() < (int)(overutilization*perQueueCapacity)) {
                        Packet pulledPacket = queueList.get(q+1).poll();
                        queueList.get(q).add(pulledPacket);
                        queueBounds.put(q, ((FullExtTcpPacket)pulledPacket).getPriority());
                    }
                }
            }
        }
    }

    @Override
    public Object poll() {
        reentrantLock.lock();
        if (logSwitchState) {
            try (FileWriter logWriter = new FileWriter(logFileName, true)) {
                logWriter.write(
                    "\nNow polling----\n"
                );
            } catch (IOException e) {
                System.err.println(e);
            }
        }
        
        try {
            if (logSwitchState) {
                try (FileWriter logWriter = new FileWriter(logFileName, true)) {
                    logWriter.write("\tBefore polling----\n");
                    logWriter.write("\tSize: " + size() + "\n");
                    logWriter.write("\t");
                    for (int q=0; q<numberQueues; ++q) {
                        logWriter.write(q + ": " + queueList.get(q).size() + ", ");
                    }
                    logWriter.write("\n");
                } catch (IOException e) {
                    System.err.println(e);
                }
            }
            
            handleUnderflow();
            
            if (logSwitchState) {
                try (FileWriter logWriter = new FileWriter(logFileName, true)) {
                    logWriter.write("\tAfter underflow handling----\n");
                    logWriter.write("\tSize: " + size() + "\n");
                    logWriter.write("\t");
                    for (int q=0; q<numberQueues; ++q) {
                        logWriter.write(q + ": " + queueList.get(q).size() + ", ");
                    }
                    logWriter.write("\n");
                } catch (IOException e) {
                    System.err.println(e);
                }
            }

            Packet packet = (Packet) queueList.get(0).poll();

            updateRound(packet);

            return packet;
        } finally {
            if (logSwitchState) {
                try (FileWriter logWriter = new FileWriter(logFileName, true)) {
                    logWriter.write("\tAfter polling----\n");
                    logWriter.write("\tSize: " + size() + "\n");
                    logWriter.write("\t");
                    for (int q=0; q<numberQueues; ++q) {
                        logWriter.write(q + ": " + queueList.get(q).size() + ", ");
                    }
                    logWriter.write("\n");
                } catch (IOException e) {
                    System.err.println(e);
                }
            }

            // reset queueBounds
            if (this.size() == 0) {
                for (int q=0; q<numberQueues; ++q) {
                    queueBounds.put(q, Long.MAX_VALUE);
                }
            }
        
            this.reentrantLock.unlock();
        }
    }

    @Override
    public int size() {
        int size = 0;
        for (int q=0; q<numberQueues; ++q) {
            size += queueList.get(q).size();
        }

        return size;
    }
    
    @Override
    public boolean isEmpty() {
        return this.size() == 0;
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
    public Object element() {
        return null;
    }

    @Override
    public Object peek() {
        return null;
    }

}
