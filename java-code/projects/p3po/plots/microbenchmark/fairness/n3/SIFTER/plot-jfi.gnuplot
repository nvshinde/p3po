set terminal pdfcairo enhanced font "Helvetica,30" size 7in,3in
set output "projects/p3po/plots/microbenchmark/fairness/n3/fc-jfi-SIFTER.pdf"

# set title "Jain's Fairness Index Over Time (PIFO)"
set xlabel "Time (ms)" font "Helvetica-Bold, 30"
set ylabel "Fairness" font "Helvetica-Bold, 30"
set yrange [0.4:1.05]
set ytics 0.2
set grid

set style line 1 lc rgb "#4DAF4A" pt 1 lw 2  # Bright Green P3PO
set style line 2 lc rgb "#377EB8" pt 2 lw 2  # Bright Blue  PIFO
set style line 3 lc rgb "#A65628" pt 3 lw 2  # Brown        SIFTER
set style line 4 lc rgb "#E41A1C" pt 4 lw 2  # Bright Red   SPPIFO
set style line 5 lc rgb "#984EA3" pt 5 lw 2  # Purple
set style line 6 lc rgb "#FF7F00" pt 6 lw 2  # Orange
set style line 7 lc rgb "#D95F02" pt 7 lw 2  # Dark Orange
set style line 8 lc rgb "#F781BF" pt 8 lw 2  # Pink

unset key
set datafile separator ","

plot "projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/jains_fairness_index.csv" using 1:2 with lines title "JFI" ls 2
