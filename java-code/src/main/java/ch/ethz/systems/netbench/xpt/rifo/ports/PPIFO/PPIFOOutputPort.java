package ch.ethz.systems.netbench.xpt.rifo.ports.PPIFO;

import ch.ethz.systems.netbench.core.network.Link;
import ch.ethz.systems.netbench.core.network.NetworkDevice;
import ch.ethz.systems.netbench.core.network.OutputPort;
import ch.ethz.systems.netbench.core.network.Packet;

public class PPIFOOutputPort extends OutputPort {
    public PPIFOOutputPort(NetworkDevice ownNetworkDevice, NetworkDevice towardsNetworkDevice, Link link, int numberQueues, int sizePerQueuePackets) {
        super(ownNetworkDevice, towardsNetworkDevice, link, new PPIFOQueue(ownNetworkDevice, numberQueues, sizePerQueuePackets));
    }

    @Override
    public void enqueue(Packet packet) {
        PPIFOEnqueue(packet);
    }
}
