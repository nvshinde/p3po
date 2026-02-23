set terminal pdfcairo
set term pdfcairo enhanced font "Helvetica,23" size 7in,5in

base_path = "projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/"

set style line 1 lc rgb "#2CA02C" pt 1 lw 2 lt 1  # Strong Green      - P3PO
set style line 2 lc rgb "#9467BD" pt 2 lw 2 lt 2  # Purple            - PIFO
set style line 3 lc rgb "#D62728" pt 3 lw 2 lt 3  # Strong Red        - SIFTER
set style line 4 lc rgb "#17BECF" pt 4 lw 2 lt 4  # Teal              - SPPIFO
set style line 5 lc rgb "#FF7F0E" pt 5 lw 2 lt 5  # Vivid Orange
set style line 6 lc rgb "#8C564B" pt 6 lw 2 lt 6  # Brownish Maroon
set style line 7 lc rgb "#1F77B4" pt 7 lw 2 lt 7  # Strong Blue
set style line 8 lc rgb "#BCBD22" pt 8 lw 2 lt 8  # Lime/Olive

unset key
# set key inside font "Helvetica,30"
set style data histograms
set style histogram errorbars gap 1 lw 1
set style fill solid 1.0 border 0
set boxwidth 1 relative
set grid ytics

set xtics format ""
set xtics nomirror

set xrange [-1:6]
# set xtics ("10K" 0, "20K" 1, "30K" 2, "50K" 3, "80K" 4, "0.2M-1M" 5, "{/Symbol \263}2M" 6)
set xtics ("10K" 0, "20K" 1, "30K" 2, "50K" 3, "80K" 4, "0.2M-1M" 5)

set datafile separator whitespace

set xlabel "Flow Sizes (Bytes)" font "Helvetica-Bold, 30"
# set key top center horizontal

####################################################################################################################################
# set key left 
set ylabel "Throughput (Gbps)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/10_throughput_per_flow.pdf'

plot base_path . '10/throughput-PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '10/throughput-P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '10/throughput-PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '10/throughput-SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '10/throughput-SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '10/throughput-RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 6, \
     base_path . '10/throughput-AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 7, \
     base_path . '10/throughput-FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

set ylabel "Throughput (Gbps)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/30_throughput_per_flow.pdf'

plot base_path . '30/throughput-PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '30/throughput-P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '30/throughput-PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '30/throughput-SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '30/throughput-SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '30/throughput-RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 6, \
     base_path . '30/throughput-AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 7, \
     base_path . '30/throughput-FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

set ylabel "Throughput (Gbps)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/50_throughput_per_flow.pdf'

plot base_path . '50/throughput-PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '50/throughput-P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '50/throughput-PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '50/throughput-SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '50/throughput-SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '50/throughput-RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 6, \
     base_path . '50/throughput-AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 7, \
     base_path . '50/throughput-FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

set ylabel "Throughput (Gbps)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/70_throughput_per_flow.pdf'

plot base_path . '70/throughput-PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '70/throughput-P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '70/throughput-PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '70/throughput-SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '70/throughput-SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '70/throughput-RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 6, \
     base_path . '70/throughput-AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 7, \
     base_path . '70/throughput-FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

set ylabel "Throughput (Gbps)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/90_throughput_per_flow.pdf'

plot base_path . '90/throughput-PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '90/throughput-P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '90/throughput-PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '90/throughput-SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '90/throughput-SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '90/throughput-RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 6, \
     base_path . '90/throughput-AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 7, \
     base_path . '90/throughput-FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

set logscale y 10
set ylabel "Throughput (Gbps)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/10_throughput-per_flow_log.pdf'

plot base_path . '10/throughput-PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '10/throughput-P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '10/throughput-PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '10/throughput-SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '10/throughput-SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '10/throughput-RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 6, \
     base_path . '10/throughput-AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 7, \
     base_path . '10/throughput-FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

set logscale y 10
set ylabel "Throughput (Gbps)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/30_throughput-per_flow_log.pdf'

plot base_path . '30/throughput-PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '30/throughput-P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '30/throughput-PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '30/throughput-SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '30/throughput-SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '30/throughput-RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 6, \
     base_path . '30/throughput-AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 7, \
     base_path . '30/throughput-FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

set logscale y 10
set ylabel "Throughput (Gbps)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/50_throughput-per_flow_log.pdf'

plot base_path . '50/throughput-PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '50/throughput-P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '50/throughput-PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '50/throughput-SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '50/throughput-SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '50/throughput-RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 6, \
     base_path . '50/throughput-AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 7, \
     base_path . '50/throughput-FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

set logscale y 10
set ylabel "Throughput (Gbps)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/70_throughput-per_flow_log.pdf'

plot base_path . '70/throughput-PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '70/throughput-P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '70/throughput-PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '70/throughput-SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '70/throughput-SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '70/throughput-RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 6, \
     base_path . '70/throughput-AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 7, \
     base_path . '70/throughput-FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

set logscale y 10
set ylabel "Throughput (Gbps)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/90_throughput-per_flow_log.pdf'

plot base_path . '90/throughput-PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '90/throughput-P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '90/throughput-PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '90/throughput-SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '90/throughput-SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '90/throughput-RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 6, \
     base_path . '90/throughput-AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 7, \
     base_path . '90/throughput-FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8