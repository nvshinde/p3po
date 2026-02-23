set terminal pdfcairo
set term pdfcairo enhanced font "Helvetica,23" size 7in,5in

base_path = "projects/p3po/plots/microbenchmark/comparisons/n3/wfq/websearch/50/"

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
set style fill solid 1.0 border -1
set boxwidth 0.9 relative
set grid ytics

set xtics format ""
set xtics nomirror

set xrange [-0.5:10.5]
# set yrange [0:800]
set yrange [0:*]
set xtics ("10K" 0, "20K" 1, "30K" 2, "50K" 3, "80K" 4, "0.2M-1M" 5, "{/Symbol \263}1M-2M" 6, "{/Symbol \263}2M-5M" 7, "{/Symbol \263}5M-10M" 8, "{/Symbol \263}10M-15M" 9, "{/Symbol \263}20M" 10)
set datafile separator whitespace

set xlabel "Flow Sizes (Bytes)" font "Helvetica-Bold, 30"
# FCTs

####################################################################################################################################
set key top center horizontal
set ylabel "No. of Packet Comparisons" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/microbenchmark/comparisons/n3/wfq/websearch/50/packet_comparisons_per_flow.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
# set logscale y 10

plot base_path . 'packet-comparisons-PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
    base_path . 'packet-comparisons-P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
    base_path . 'packet-comparisons-PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3