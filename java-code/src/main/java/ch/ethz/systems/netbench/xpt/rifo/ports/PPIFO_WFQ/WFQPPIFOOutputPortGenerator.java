package ch.ethz.systems.netbench.xpt.rifo.ports.PPIFO_WFQ;

import ch.ethz.systems.netbench.core.log.SimulationLogger;
import ch.ethz.systems.netbench.core.network.Link;
import ch.ethz.systems.netbench.core.network.NetworkDevice;
import ch.ethz.systems.netbench.core.network.OutputPort;
import ch.ethz.systems.netbench.core.run.infrastructure.OutputPortGenerator;

public class WFQPPIFOOutputPortGenerator extends OutputPortGenerator {
    private final int numberQueues;
    private final int sizePerQueuePackets;
    
    public WFQPPIFOOutputPortGenerator(int numberQueues, int sizePerQueuePackets) {
        this.numberQueues = numberQueues;
        this.sizePerQueuePackets = sizePerQueuePackets;

        SimulationLogger.logInfo("Port", "P3PO(numberQueues=" + numberQueues + ", sizePerQueuePackets=" + sizePerQueuePackets + ", underutilizedLimit=" + ", overutilizedLimit=" + ")");
    }

    @Override
    public OutputPort generate(NetworkDevice ownNetworkDevice, NetworkDevice towardsNetworkDevice, Link link) {
        return new WFQPPIFOOutputPort(ownNetworkDevice, towardsNetworkDevice, link, this.numberQueues, this.sizePerQueuePackets);
    }
}
