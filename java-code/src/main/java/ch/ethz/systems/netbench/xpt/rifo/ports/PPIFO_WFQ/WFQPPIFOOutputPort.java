package ch.ethz.systems.netbench.xpt.rifo.ports.PPIFO_WFQ;

import ch.ethz.systems.netbench.core.network.Link;
import ch.ethz.systems.netbench.core.network.NetworkDevice;
import ch.ethz.systems.netbench.core.network.OutputPort;
import ch.ethz.systems.netbench.core.network.Packet;

public class WFQPPIFOOutputPort extends OutputPort {
    public WFQPPIFOOutputPort(NetworkDevice ownNetworkDevice, NetworkDevice towardsNetworkDevice, Link link, int numberQueues, int sizePerQueuePackets) {
        super(ownNetworkDevice, towardsNetworkDevice, link, new WFQPPIFOQueue(ownNetworkDevice, numberQueues, sizePerQueuePackets));
    }

    @Override
    public void enqueue(Packet packet) {
        WFQPPIFOEnqueue(packet);
    }
}
