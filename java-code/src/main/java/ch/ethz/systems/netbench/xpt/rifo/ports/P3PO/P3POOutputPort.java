package ch.ethz.systems.netbench.xpt.rifo.ports.P3PO;

import ch.ethz.systems.netbench.core.network.Link;
import ch.ethz.systems.netbench.core.network.NetworkDevice;
import ch.ethz.systems.netbench.core.network.OutputPort;
import ch.ethz.systems.netbench.core.network.Packet;

public class P3POOutputPort extends OutputPort {
    public P3POOutputPort(NetworkDevice ownNetworkDevice, NetworkDevice towardsNetworkDevice, Link link, int numberQueues, int sizePerQueuePackets, double underutilization, double overutilization) {
        super(ownNetworkDevice, towardsNetworkDevice, link, new P3POQueue(ownNetworkDevice, numberQueues, sizePerQueuePackets, underutilization, overutilization));
    }

    @Override
    public void enqueue(Packet packet) {
        P3POEnqueue(packet);
    }
}
