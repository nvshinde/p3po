package ch.ethz.systems.netbench.xpt.rifo.ports.SIFTER;

import ch.ethz.systems.netbench.core.log.SimulationLogger;
import ch.ethz.systems.netbench.core.network.*;
import ch.ethz.systems.netbench.core.run.infrastructure.OutputPortGenerator;

public class SIFTEROutputPortGenerator extends OutputPortGenerator{
    private final int numFifos;
    private final int fifoSize;
    private final int pifoSize;
    private final int binSize;
    private final double threshold;

    public SIFTEROutputPortGenerator(int numFifos, int fifoSize, int pifoSize, int binSize, double threshold) {
        this.numFifos = numFifos;
        this.fifoSize = fifoSize;
        this.pifoSize = pifoSize;
        this.binSize = binSize;
        this.threshold = threshold;

        SimulationLogger.logInfo("Port", "SIFTER(numFifos=" + numFifos + " fifoSize=" + fifoSize + " pifoSize=" + pifoSize + " bucketSize=" + binSize + " threshold=" + threshold + ")");
    }

    @Override
    public OutputPort generate(NetworkDevice ownNetworkDevice, NetworkDevice towardsNetworkDevice, Link link) {
        return new SIFTEROutputPort(ownNetworkDevice, towardsNetworkDevice, link, numFifos, fifoSize, pifoSize, binSize, threshold);
    }
    
}