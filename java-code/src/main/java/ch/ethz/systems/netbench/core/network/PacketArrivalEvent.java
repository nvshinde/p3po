package ch.ethz.systems.netbench.core.network;

import ch.ethz.systems.netbench.core.Simulator;
import ch.ethz.systems.netbench.core.log.SimulationLogger;
import ch.ethz.systems.netbench.ext.basic.TcpHeader;

import static ch.ethz.systems.netbench.core.Simulator.getConfiguration;

/**
 * Event for the complete arrival of a packet in its entirety.
 */
public class PacketArrivalEvent extends Event {

    private final NetworkDevice arrivalNetworkDevice;
    private final Packet packet;

    private final boolean packetDelayLogEnable;
    private final boolean packetComparisonsLogEnable;

    /**
     * Packet arrival event constructor.
     *
     * @param timeFromNowNs             Time in simulation nanoseconds from now
     * @param packet                    Packet instance which will arrive
     * @param arrivalNetworkDevice      Network device at which the packet arrives
     */
    PacketArrivalEvent(long timeFromNowNs, Packet packet, NetworkDevice arrivalNetworkDevice) {
        super(timeFromNowNs);
        this.packet = packet;
        this.arrivalNetworkDevice = arrivalNetworkDevice;
        packetDelayLogEnable = getConfiguration().getBooleanPropertyWithDefault("enable_log_end_to_end_delay", false);
        packetComparisonsLogEnable = getConfiguration().getBooleanPropertyWithDefault("enable_log_packet_comparisons", false);
    }

    @Override
    public void trigger() {
        arrivalNetworkDevice.receive(packet);

        long arrivalTime = Simulator.getCurrentTime();
        long departureTime = packet.getDepartureTime();
        long endToEndDelay = arrivalTime - departureTime;
        
        TcpHeader tcpHeader = (TcpHeader) packet;
        if (arrivalNetworkDevice.identifier == tcpHeader.getDestinationId()) {
            if (packetDelayLogEnable) {
                SimulationLogger.logEndToEndDelay(tcpHeader.getFlowId(), tcpHeader.getSourceId(), tcpHeader.getDestinationId(), endToEndDelay);
            }

            if (packetComparisonsLogEnable) {
                SimulationLogger.logPacketComparisons(tcpHeader.getFlowId(), tcpHeader.getSourceId(), tcpHeader.getDestinationId(), packet.getComparisons());
            }
        }
    }

    @Override
    public String toString() {
        return "PacketArrivalEvent<" + arrivalNetworkDevice.getIdentifier() + ", " + this.getTime() + ", " + this.packet + ">";
    }

}
