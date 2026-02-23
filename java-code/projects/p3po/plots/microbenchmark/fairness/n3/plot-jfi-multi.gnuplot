set style line 1 lc rgb "#2CA02C" pt 1 lw 2 lt 1  # Strong Green      - P3PO
set style line 2 lc rgb "#9467BD" pt 2 lw 2 lt 2  # Purple            - PIFO
set style line 3 lc rgb "#D62728" pt 3 lw 2 lt 3  # Strong Red        - SIFTER
set style line 4 lc rgb "#17BECF" pt 4 lw 2 lt 4  # Teal              - SPPIFO
set style line 5 lc rgb "#FF7F0E" pt 5 lw 2 lt 5  # Vivid Orange
set style line 6 lc rgb "#8C564B" pt 6 lw 2 lt 6  # Brownish Maroon
set style line 7 lc rgb "#1F77B4" pt 7 lw 2 lt 7  # Strong Blue
set style line 8 lc rgb "#BCBD22" pt 8 lw 2 lt 8  # Lime/Olive

set terminal pdfcairo enhanced font "Helvetica,20" size 5in,14in
set output "projects/p3po/plots/microbenchmark/fairness/n3/fc-jfi-multi.pdf"

set datafile separator ","

set tmargin 0.5
set bmargin 3
set lmargin 7
set rmargin 2

set multiplot layout 8, 1

set yrange [0.4:1.05]
set ytics ("0.4" 0.4, "0.6" 0.6, "0.8" 0.8, "1.0" 1.0)
set grid ytics

unset xlabel
set ylabel "PIFO"
plot "projects/p3po/plots/microbenchmark/fairness/n3/PIFO/jains_fairness_index.csv" using 1:2 with lines ls 1 notitle

unset xlabel
set ylabel "P3PO"
plot "projects/p3po/plots/microbenchmark/fairness/n3/P3PO/jains_fairness_index.csv" using 1:2 with lines ls 2 notitle

unset xlabel
set ylabel "PPQA"
plot "projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/jains_fairness_index.csv" using 1:2 with lines ls 3 notitle

unset xlabel
set ylabel "SIFTER"
plot "projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/jains_fairness_index.csv" using 1:2 with lines ls 4 notitle

unset xlabel
set ylabel "SPPIFO"
set xlabel "Time (ms)"
plot "projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/jains_fairness_index.csv" using 1:2 with lines ls 5 notitle

unset xlabel
set ylabel "AIFO"
set xlabel "Time (ms)"
plot "projects/p3po/plots/microbenchmark/fairness/n3/AIFO/jains_fairness_index.csv" using 1:2 with lines ls 6 notitle

unset xlabel
set ylabel "RIFO"
set xlabel "Time (ms)"
plot "projects/p3po/plots/microbenchmark/fairness/n3/RIFO/jains_fairness_index.csv" using 1:2 with lines ls 7 notitle

unset xlabel
set ylabel "FIFO"
set xlabel "Time (ms)"
plot "projects/p3po/plots/microbenchmark/fairness/n3/FIFO/jains_fairness_index.csv" using 1:2 with lines ls 8 notitle
