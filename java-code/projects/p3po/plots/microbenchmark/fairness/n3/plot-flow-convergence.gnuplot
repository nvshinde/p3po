set terminal pdfcairo
set term pdfcairo enhanced font "Helvetica,30" size 7in,5in

# set key top right
# set key outside top horizontal font "Helvetica-Bold, 20"
unset key

# set title "Flow Convergence"
set xlabel "Time (ms)" font "Helvetica-Bold, 30"
set ylabel "Normalized Throughput" font "Helvetica-Bold, 30"

# set yrange [0:500]
# set ytics ("50" 50, "150" 150, "250" 250, "350" 350, "450" 450)
set grid

set datafile separator ','

set style line 1 lc rgb "#2CA02C" pt 1 lw 2 lt 1  # Strong Green      - P3PO
set style line 2 lc rgb "#9467BD" pt 2 lw 2 lt 2  # Purple            - PIFO
set style line 3 lc rgb "#D62728" pt 3 lw 2 lt 3  # Strong Red        - SIFTER
set style line 4 lc rgb "#17BECF" pt 4 lw 2 lt 4  # Teal              - SPPIFO
set style line 5 lc rgb "#FF7F0E" pt 5 lw 2 lt 5  # Vivid Orange
set style line 6 lc rgb "#8C564B" pt 6 lw 2 lt 6  # Brownish Maroon
set style line 7 lc rgb "#1F77B4" pt 7 lw 2 lt 7  # Strong Blue
set style line 8 lc rgb "#BCBD22" pt 8 lw 2 lt 8  # Lime/Olive

set output "projects/p3po/plots/microbenchmark/fairness/n3/fc-PIFO.pdf"
# set title 'PIFO' font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 0" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 1" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 2" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 3" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 4" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 5" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 6" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 7" ls 8

set output "projects/p3po/plots/microbenchmark/fairness/n3/fc-RIFO.pdf"
# set title 'RIFO' font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 0" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 1" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 2" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 3" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 4" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 5" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 6" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 7" ls 8

set output "projects/p3po/plots/microbenchmark/fairness/n3/fc-AIFO.pdf"
# set title 'AIFO' font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 0" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 1" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 2" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 3" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 4" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 5" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 6" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 7" ls 8

set output "projects/p3po/plots/microbenchmark/fairness/n3/fc-FIFO.pdf"
# set title 'FIFO' font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 0" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 1" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 2" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 3" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 4" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 5" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 6" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 7" ls 8

set output "projects/p3po/plots/microbenchmark/fairness/n3/fc-PPIFO.pdf"
# set title 'PPIFO' font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 0" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 1" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 2" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 3" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 4" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 5" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 6" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 7" ls 8

set output "projects/p3po/plots/microbenchmark/fairness/n3/fc-P3PO.pdf"
# set title 'P3PO-0.85' font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 8

set output "projects/p3po/plots/microbenchmark/fairness/n3/fc-SPPIFO.pdf"
# set title 'SPPIFO' font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 8

set output "projects/p3po/plots/microbenchmark/fairness/n3/fc-SIFTER.pdf"
# set title 'SIFTER' font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 8

set term pdfcairo enhanced font "Helvetica,16" size 14in,5in
set output "projects/p3po/plots/microbenchmark/fairness/n3/flow_convergence.pdf"

set ylabel "Normalized Throughput" font "Helvetica-Bold, 20"
set grid
set datafile separator ','

set multiplot layout 2,4 rowsfirst
# set key outside bottom

unset xlabel
set title "PIFO" font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 0" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 1" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 2" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 3" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 4" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 5" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 6" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PIFO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "Flow 7" ls 8

unset ylabel
set title "P3PO" font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/P3PO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 8

unset ylabel
set title "PPQA" font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 8

set title "SIFTER" font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 8
  


set xlabel "Time (ms)" font "Helvetica-Bold, 20"
set ylabel "Normalized Throughput" font "Helvetica-Bold, 20"

set title "SPPIFO" font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 8

unset ylabel
set title "AIFO" font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/AIFO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 8

set title "RIFO" font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/RIFO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 8


set title "FIFO" font "Helvetica-Bold, 20"
plot \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_0_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 1, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_1_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 2, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_2_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 3, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_3_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 4, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_4_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 5, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_5_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 6, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_6_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 7, \
  'projects/p3po/plots/microbenchmark/fairness/n3/FIFO/flow_7_throughput.csv' using ($5/1000000):($4/10000) with lines title "" ls 8



# End the multiplot
unset multiplot
