package ch.ethz.systems.netbench.xpt.rifo.ports.SIFTER_WFQ;

import ch.ethz.systems.netbench.core.network.*;

public class WFQSIFTEROutputPort extends OutputPort {
    public WFQSIFTEROutputPort (NetworkDevice ownNetworkDevice, NetworkDevice targetNetworkDevice, Link link, int numFifos, int fifoSize, int pifoSize, int binSize, double threshold) {
        super(ownNetworkDevice, targetNetworkDevice, link, new WFQSIFTERQueue(ownNetworkDevice, numFifos, fifoSize, pifoSize, binSize, threshold));
    }

    @Override
    public void enqueue(Packet packet) {
        WFQSIFTEREnqueue(packet);
    }
}
