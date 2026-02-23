package ch.ethz.systems.netbench.xpt.rifo.ports.PPIFO_WFQ;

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

public class WFQPPIFOQueue implements Queue {
    private final int numberQueues;
    private final ArrayList<PriorityBlockingQueue<Packet>> queueList;
    private final int perQueueCapacity;

    private final Map<Long, Integer> flowMap;       // flow -> queue id

    private int ownId;
    private Lock reentrantLock;

    private String logFileName = "";
    boolean logSwitchState = false;

    private final Map<Long, Long> last_finishTime;
    private long round;

    public WFQPPIFOQueue(NetworkDevice ownNetworkDevice, int numberQueues, int sizePerQueuePackets) {
        this.numberQueues = numberQueues;
        this.perQueueCapacity = sizePerQueuePackets;
        
        this.queueList = new ArrayList<PriorityBlockingQueue<Packet>>();

        this.flowMap = new HashMap<Long, Integer>();

        this.ownId = ownNetworkDevice.getIdentifier();
        this.reentrantLock = new ReentrantLock();

        this.logFileName = "switches-log/sw_" + ownId + ".log";

        PriorityBlockingQueue<Packet> pifo = null;
        for (int i=0; i<this.numberQueues; ++i) {
            pifo = new PriorityBlockingQueue<Packet>();
            this.queueList.add(pifo);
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
        PriorityHeader header = (PriorityHeader) p;
        long rank = header.getPriority();

        round = rank;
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
            
            FullExtTcpPacket packet = (FullExtTcpPacket)o;
            FullExtTcpPacket droppedPacket = null;
            long rank = computeRank(packet);

            PriorityHeader header = (PriorityHeader) packet;
            header.setPriority(rank);

            long enqueueTime = Simulator.getEnqueueCounter();
            packet.setEnqueueTime(enqueueTime);
            Simulator.setEnqueueCounter(enqueueTime+1);
            
            // if flow belongs to a queue, add it to the same queue, drop if overflow
            // else add flow to least occupied queue
            if (flowMap.containsKey(packet.getFlowId())) {
                int queueId = flowMap.get(packet.getFlowId());

                queueList.get(queueId).offer(packet);

                // comparisons
                FullExtTcpPacket[] linearPIFO = queueList.get(queueId).toArray(new FullExtTcpPacket[0]);
                Arrays.sort(linearPIFO);

                long count = 0;
                for (FullExtTcpPacket tmp : linearPIFO) {
                    count += 1L;
                    if (packet == tmp) {
                        break;
                    }
                }
                packet.addComparisons(this.queueList.get(queueId).size() - count);

                if (queueList.get(queueId).size() > perQueueCapacity) {
                    // drop the least priority packet of that flow

                    FullExtTcpPacket[] linearPifo = queueList.get(queueId).toArray(new FullExtTcpPacket[0]);
                    Arrays.sort(linearPifo);

                    FullExtTcpPacket lastPacket = linearPifo[queueList.get(queueId).size()-1];
                    queueList.get(queueId).remove(lastPacket);

                    droppedPacket = lastPacket;
                }
            } else {
                int selectedQueueSize = Integer.MAX_VALUE;
                int selectedQueue = -1;
                long selectedQueueRank = -1;

                for (int q=0; q<this.numberQueues; ++q) {
                    int queueSize = queueList.get(q).size();
                    long queueRank = Long.MAX_VALUE;
                    
                    if (queueSize < selectedQueueSize) {
                        selectedQueue = q;
                        selectedQueueSize = queueSize;
                        selectedQueueRank = queueRank;

                        if (selectedQueueSize == 0)
                            break;

                    } else if (queueSize == selectedQueueSize) {
                        FullExtTcpPacket[] linearPifo = this.queueList.get(q).toArray(new FullExtTcpPacket[0]);
                        Arrays.sort(linearPifo);

                        queueRank = linearPifo[queueSize-1].getPriority();
                        if (queueRank > selectedQueueRank) {
                            selectedQueue = q;
                            selectedQueueSize = queueSize;
                            selectedQueueRank = queueRank;
                        }
                    }
                }

                queueList.get(selectedQueue).offer(packet);

                // comparisons
                FullExtTcpPacket[] linearPIFO = queueList.get(selectedQueue).toArray(new FullExtTcpPacket[0]);
                Arrays.sort(linearPIFO);

                long count = 0;
                for (FullExtTcpPacket tmp : linearPIFO) {
                    count += 1L;
                    if (packet == tmp) {
                        break;
                    }
                }
                packet.addComparisons(this.queueList.get(selectedQueue).size() - count);
                
                if (queueList.get(selectedQueue).size() > perQueueCapacity) {
                    FullExtTcpPacket[] linerPifo = queueList.get(selectedQueue).toArray(new FullExtTcpPacket[0]);
                    Arrays.sort(linerPifo);

                    FullExtTcpPacket lastPacket = linerPifo[queueList.get(selectedQueue).size()-1];
                    queueList.get(selectedQueue).remove(lastPacket);

                    droppedPacket = lastPacket;
                }
            }

            if (droppedPacket != null) {
                long finishingTime_update = last_finishTime.get(droppedPacket.getFlowId()) - (long)((double)droppedPacket.getSizeBit()/8);
                last_finishTime.put(droppedPacket.getFlowId(), finishingTime_update);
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


    @Override
    public Object poll() {
        this.reentrantLock.lock();

        try {
            Packet p = null;

            long minEnqueueTime = Long.MAX_VALUE;
            long minrank = Long.MAX_VALUE;

            int selectedQueue = -1;
            for (int q=0; q<this.numberQueues; ++q) {
                FullExtTcpPacket tmp = (FullExtTcpPacket) this.queueList.get(q).peek();
                if (tmp != null) {
                    if (tmp.getPriority() < minrank) {
                        selectedQueue = q;
                        minrank = tmp.getPriority();
                        minEnqueueTime = tmp.getEnqueueTime();
                    }

                    if (tmp.getPriority() == minrank && tmp.getEnqueueTime() < minEnqueueTime) {
                        selectedQueue = q;
                        minrank = tmp.getPriority();
                        minEnqueueTime = tmp.getEnqueueTime();
                    }
                }
            }

            if (selectedQueue != -1) {
                p = this.queueList.get(selectedQueue).poll();
                updateRound(p);
            }
            return p;
        } finally {
            this.reentrantLock.unlock();
        }
    }

    @Override
    public int size() {
        int size = 0;
        for (int q=0; q<queueList.size(); ++q) {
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
