set style line 1 lc rgb "#2CA02C" pt 1 lw 2 lt 1  # Strong Green      - P3PO
set style line 2 lc rgb "#9467BD" pt 2 lw 2 lt 2  # Purple            - PIFO
set style line 3 lc rgb "#D62728" pt 3 lw 2 lt 3  # Strong Red        - SIFTER
set style line 4 lc rgb "#17BECF" pt 4 lw 2 lt 4  # Teal              - SPPIFO
set style line 5 lc rgb "#FF7F0E" pt 5 lw 2 lt 5  # Vivid Orange
set style line 6 lc rgb "#8C564B" pt 6 lw 2 lt 6  # Brownish Maroon
set style line 7 lc rgb "#1F77B4" pt 7 lw 2 lt 7  # Strong Blue
set style line 8 lc rgb "#BCBD22" pt 8 lw 2 lt 8  # Lime/Olive

set terminal pdfcairo enhanced font "Helvetica,20" size 14in,5in
set output "projects/p3po/plots/microbenchmark/fairness/n3/fc-jfi-multi2.pdf"

set datafile separator ","

set multiplot layout 2, 4

set yrange [0.4:1.05]
set ytics ("0.4" 0.4, "0.6" 0.6, "0.8" 0.8, "1.0" 1.0)
set grid ytics

unset xlabel
set ylabel "JFI"
set title "PIFO" font "Helvetica-Bold, 20"
plot "projects/p3po/plots/microbenchmark/fairness/n3/PIFO/jains_fairness_index.csv" using 1:2 with lines ls 1 title ""
unset ylabel
set title "P3PO" font "Helvetica-Bold, 20"
plot "projects/p3po/plots/microbenchmark/fairness/n3/P3PO/jains_fairness_index.csv" using 1:2 with lines ls 2 title ""

set title "PPQA" font "Helvetica-Bold, 20"
plot "projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/jains_fairness_index.csv" using 1:2 with lines ls 3 title ""

set title "SIFTER" font "Helvetica-Bold, 20"
plot "projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/jains_fairness_index.csv" using 1:2 with lines ls 4 title ""

set xlabel "Time (ms)"
set ylabel "JFI"
set title "SPPIFO" font "Helvetica-Bold, 20"
plot "projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/jains_fairness_index.csv" using 1:2 with lines ls 5 title ""

unset ylabel
set xlabel "Time (ms)"
set title "AIFO" font "Helvetica-Bold, 20"
plot "projects/p3po/plots/microbenchmark/fairness/n3/AIFO/jains_fairness_index.csv" using 1:2 with lines ls 6 title ""

set xlabel "Time (ms)"
set title "RIFO" font "Helvetica-Bold, 20"
plot "projects/p3po/plots/microbenchmark/fairness/n3/RIFO/jains_fairness_index.csv" using 1:2 with lines ls 7 title ""

set xlabel "Time (ms)"
set title "FIFO" font "Helvetica-Bold, 20"
plot "projects/p3po/plots/microbenchmark/fairness/n3/FIFO/jains_fairness_index.csv" using 1:2 with lines ls 8 title ""
