package ch.ethz.systems.netbench.xpt.rifo.ports.SIFTER;

import ch.ethz.systems.netbench.core.network.*;

public class SIFTEROutputPort extends OutputPort {
    public SIFTEROutputPort (NetworkDevice ownNetworkDevice, NetworkDevice targetNetworkDevice, Link link, int numFifos, int fifoSize, int pifoSize, int binSize, double threshold) {
        super(ownNetworkDevice, targetNetworkDevice, link, new SIFTERQueue(ownNetworkDevice, numFifos, fifoSize, pifoSize, binSize, threshold));
    }

    @Override
    public void enqueue(Packet packet) {
        SIFTEREnqueue(packet);
    }
}
