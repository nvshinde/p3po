package ch.ethz.systems.netbench.xpt.rifo.ports.PPIFO;

import ch.ethz.systems.netbench.core.log.SimulationLogger;
import ch.ethz.systems.netbench.core.network.Link;
import ch.ethz.systems.netbench.core.network.NetworkDevice;
import ch.ethz.systems.netbench.core.network.OutputPort;
import ch.ethz.systems.netbench.core.run.infrastructure.OutputPortGenerator;

public class PPIFOOutputPortGenerator extends OutputPortGenerator {
    private final int numberQueues;
    private final int sizePerQueuePackets;
    
    public PPIFOOutputPortGenerator(int numberQueues, int sizePerQueuePackets) {
        this.numberQueues = numberQueues;
        this.sizePerQueuePackets = sizePerQueuePackets;

        SimulationLogger.logInfo("Port", "PPIFO(numberQueues=" + numberQueues + ", sizePerQueuePackets=" + sizePerQueuePackets + ", underutilizedLimit=" + ", overutilizedLimit=" + ")");
    }

    @Override
    public OutputPort generate(NetworkDevice ownNetworkDevice, NetworkDevice towardsNetworkDevice, Link link) {
        return new PPIFOOutputPort(ownNetworkDevice, towardsNetworkDevice, link, this.numberQueues, this.sizePerQueuePackets);
    }
}
