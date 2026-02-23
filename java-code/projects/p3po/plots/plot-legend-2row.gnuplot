# set terminal pdfcairo enhanced font "Helvetica,30" size 7in,1in
# set output 'projects/pllpifo/plots/microbenchmark/fct/incast/schedulers-legend.pdf'

# unset border
# unset tics
# unset xlabel
# unset ylabel
# unset title

# set tmargin 0.5
# set bmargin 0.5


# set xrange [0:1]
# set yrange [0:1]
# set size ratio 0.2


# set key outside center top horizontal font "Helvetica-Bold,25"


# set style line 1 lc rgb "#E41A1C" pt 1 lw 2  # Bright Red
# set style line 2 lc rgb "#377EB8" pt 2 lw 2  # Bright Blue
# set style line 3 lc rgb "#4DAF4A" pt 3 lw 2  # Bright Green
# set style line 4 lc rgb "#984EA3" pt 4 lw 2  # Purple
# set style line 5 lc rgb "#FF7F00" pt 5 lw 2  # Orange
# set style line 6 lc rgb "#D95F02" pt 6 lw 2  # Dark Orange




# plot \
#   NaN title "PIFO" ls 1, \
#   NaN title "P3PO-0.50" ls 2, \
#   NaN title "P3PO-0.75" ls 3, \
#   NaN title "P3PO-0.85" ls 4, \
#   NaN title "SIFTER" ls 5, \
#   NaN title "SPPIFO" ls 6

set terminal pdfcairo enhanced font "Helvetica,30" size 10in,0.75in
set output 'projects/p3po/plots/schedulers-legend-2rows.pdf'

unset border
unset tics
unset xlabel
unset ylabel
unset title

set tmargin 0.5
set bmargin 0.5

set xrange [0:1]
set yrange [0:1]
set size ratio 0.2

# set key outside center top horizontal font "Helvetica-Bold,25"
set key outside center top horizontal font "Helvetica-Bold,25" maxcols 8

# Set box styles (use filled boxes)
set style fill solid 1.0 border -1
set boxwidth 0.5

set style line 1 lc rgb "#2CA02C" pt 1 lw 2 lt 1  # Strong Green      - P3PO
set style line 2 lc rgb "#9467BD" pt 2 lw 2 lt 2  # Purple            - PIFO
set style line 3 lc rgb "#D62728" pt 3 lw 2 lt 3  # Strong Red        - SIFTER
set style line 4 lc rgb "#17BECF" pt 4 lw 2 lt 4  # Teal              - SPPIFO
set style line 5 lc rgb "#FF7F0E" pt 5 lw 2 lt 5  # Vivid Orange
set style line 6 lc rgb "#8C564B" pt 6 lw 2 lt 6  # Brownish Maroon
set style line 7 lc rgb "#1F77B4" pt 7 lw 2 lt 7  # Strong Blue
set style line 8 lc rgb "#BCBD22" pt 8 lw 2 lt 8  # Lime/Olive


plot \
  '-' using 1:2:3 with boxes title "PIFO" ls 1, \
  '-' using 1:2:3 with boxes title "P3PO" ls 2, \
  '-' using 1:2:3 with boxes title "PPQA" ls 3, \
  '-' using 1:2:3 with boxes title "SIFTER" ls 4, \
  '-' using 1:2:3 with boxes title "SPPIFO" ls 5, \
  '-' using 1:2:3 with boxes title "AIFO" ls 6, \
  '-' using 1:2:3 with boxes title "RIFO" ls 7, \
  '-' using 1:2:3 with boxes title "FIFO" ls 8
  

# Data blocks (x, y, dummy third column for placeholder)
0 0.5 0
e
1 0.5 0
e
2 0.5 0
e
3 0.5 0
e
4 0.5 0
e
5 0.5 0
e
6 0.5 0
e
7 0.5 0
e