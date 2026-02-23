package ch.ethz.systems.netbench.xpt.rifo.ports.P3PO_WFQ;

import ch.ethz.systems.netbench.core.network.Link;
import ch.ethz.systems.netbench.core.network.NetworkDevice;
import ch.ethz.systems.netbench.core.network.OutputPort;
import ch.ethz.systems.netbench.core.network.Packet;

public class WFQP3POOutputPort extends OutputPort {
    public WFQP3POOutputPort(NetworkDevice ownNetworkDevice, NetworkDevice towardsNetworkDevice, Link link, int numberQueues, int sizePerQueuePackets, double underutilization, double overutilization) {
        super(ownNetworkDevice, towardsNetworkDevice, link, new WFQP3POQueue(ownNetworkDevice, numberQueues, sizePerQueuePackets, underutilization, overutilization));
    }

    @Override
    public void enqueue(Packet packet) {
        WFQP3POEnqueue(packet);
    }
}
