package ch.ethz.systems.netbench.xpt.rifo.ports.P3PO;

import ch.ethz.systems.netbench.core.log.SimulationLogger;
import ch.ethz.systems.netbench.core.network.Link;
import ch.ethz.systems.netbench.core.network.NetworkDevice;
import ch.ethz.systems.netbench.core.network.OutputPort;
import ch.ethz.systems.netbench.core.run.infrastructure.OutputPortGenerator;

public class P3POOutputPortGenerator extends OutputPortGenerator {
    private final int numberQueues;
    private final int sizePerQueuePackets;
    private final double underutilization;
    private final double overutilization;
    
    public P3POOutputPortGenerator(int numberQueues, int sizePerQueuePackets, double underutilization, double overutilization) {
        this.numberQueues = numberQueues;
        this.sizePerQueuePackets = sizePerQueuePackets;
        this.underutilization = underutilization;
        this.overutilization = overutilization;

        SimulationLogger.logInfo("Port", "P3PO(numberQueues=" + numberQueues + ", sizePerQueuePackets=" + sizePerQueuePackets + ", underutilizedLimit=" + underutilization + ", overutilizedLimit=" + overutilization + ")");
    }

    @Override
    public OutputPort generate(NetworkDevice ownNetworkDevice, NetworkDevice towardsNetworkDevice, Link link) {
        return new P3POOutputPort(ownNetworkDevice, towardsNetworkDevice, link, this.numberQueues, this.sizePerQueuePackets, this.underutilization, this.overutilization);
    }
}
