set terminal pdfcairo
set term pdfcairo enhanced font "Helvetica,23" size 12in,5in

base_path = "projects/p3po/plots/vary_load/STAR/pfabric/datamining/"

set style line 1 lc rgb "#2CA02C" pt 1 lw 2 lt 1  # Strong Green      - P3PO
set style line 2 lc rgb "#9467BD" pt 2 lw 2 lt 2  # Purple            - PIFO
set style line 3 lc rgb "#D62728" pt 3 lw 2 lt 3  # Strong Red        - SIFTER
set style line 4 lc rgb "#17BECF" pt 4 lw 2 lt 4  # Teal              - SPPIFO
set style line 5 lc rgb "#FF7F0E" pt 5 lw 2 lt 5  # Vivid Orange
set style line 6 lc rgb "#8C564B" pt 6 lw 2 lt 6  # Brownish Maroon
set style line 7 lc rgb "#1F77B4" pt 7 lw 2 lt 7  # Strong Blue
set style line 8 lc rgb "#BCBD22" pt 8 lw 2 lt 8  # Lime/Olive


# set key inside
unset key
set style data histograms
set style histogram errorbars gap 1 lw 1
set style fill solid 1.0 border 0
set boxwidth 1 relative
set grid ytics

set xtics format ""
set xtics nomirror

set xrange [-1:5]
set xtics ("10" 0, "30" 1, "50" 2, "70" 3, "90" 4)

set datafile separator whitespace

set xlabel "Load" font "Helvetica-Bold, 30"
# FCTs

set key top center horizontal

####################################################################################################################################
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/10KB_mean_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . '10KB_mean_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '10KB_mean_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '10KB_mean_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '10KB_mean_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '10KB_mean_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '10KB_mean_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . '10KB_mean_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . '10KB_mean_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/10KB_median_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . '10KB_median_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '10KB_median_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '10KB_median_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '10KB_median_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '10KB_median_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '10KB_median_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . '10KB_median_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . '10KB_median_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/20KB_mean_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . '20KB_mean_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '20KB_mean_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '20KB_mean_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '20KB_mean_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '20KB_mean_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '20KB_mean_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . '20KB_mean_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . '20KB_mean_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/20KB_median_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . '20KB_median_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '20KB_median_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '20KB_median_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '20KB_median_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '20KB_median_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '20KB_median_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . '20KB_median_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . '20KB_median_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/30KB_mean_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . '30KB_mean_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '30KB_mean_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '30KB_mean_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '30KB_mean_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '30KB_mean_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '30KB_mean_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . '30KB_mean_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . '30KB_mean_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/30KB_median_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . '30KB_median_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '30KB_median_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '30KB_median_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '30KB_median_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '30KB_median_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '30KB_median_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . '30KB_median_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . '30KB_median_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/50KB_mean_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . '50KB_mean_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '50KB_mean_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '50KB_mean_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '50KB_mean_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '50KB_mean_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '50KB_mean_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . '50KB_mean_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . '50KB_mean_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/50KB_median_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . '50KB_median_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '50KB_median_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '50KB_median_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '50KB_median_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '50KB_median_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '50KB_median_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . '50KB_median_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . '50KB_median_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/80KB_mean_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . '80KB_mean_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '80KB_mean_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '80KB_mean_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '80KB_mean_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '80KB_mean_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '80KB_mean_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . '80KB_mean_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . '80KB_mean_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/80KB_median_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . '80KB_median_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '80KB_median_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '80KB_median_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '80KB_median_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '80KB_median_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '80KB_median_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . '80KB_median_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . '80KB_median_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/200KB-1MB_mean_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . '200KB-1MB_mean_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '200KB-1MB_mean_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '200KB-1MB_mean_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '200KB-1MB_mean_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '200KB-1MB_mean_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '200KB-1MB_mean_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . '200KB-1MB_mean_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . '200KB-1MB_mean_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/200KB-1MB_median_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . '200KB-1MB_median_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . '200KB-1MB_median_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . '200KB-1MB_median_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . '200KB-1MB_median_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . '200KB-1MB_median_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . '200KB-1MB_median_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . '200KB-1MB_median_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . '200KB-1MB_median_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/all_mean_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . 'all_mean_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . 'all_mean_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . 'all_mean_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . 'all_mean_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . 'all_mean_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . 'all_mean_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . 'all_mean_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . 'all_mean_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/all_median_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . 'all_median_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . 'all_median_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . 'all_median_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . 'all_median_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . 'all_median_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . 'all_median_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . 'all_median_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . 'all_median_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/gt_1MB-2MB_mean_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . 'gt_1MB-2MB_mean_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . 'gt_1MB-2MB_mean_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . 'gt_1MB-2MB_mean_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . 'gt_1MB-2MB_mean_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . 'gt_1MB-2MB_mean_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . 'gt_1MB-2MB_mean_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . 'gt_1MB-2MB_mean_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . 'gt_1MB-2MB_mean_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/gt_1MB-2MB_median_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . 'gt_1MB-2MB_median_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . 'gt_1MB-2MB_median_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . 'gt_1MB-2MB_median_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . 'gt_1MB-2MB_median_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . 'gt_1MB-2MB_median_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . 'gt_1MB-2MB_median_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . 'gt_1MB-2MB_median_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . 'gt_1MB-2MB_median_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/gt_2MB-5MB_mean_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . 'gt_2MB-5MB_mean_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . 'gt_2MB-5MB_mean_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . 'gt_2MB-5MB_mean_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . 'gt_2MB-5MB_mean_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . 'gt_2MB-5MB_mean_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . 'gt_2MB-5MB_mean_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . 'gt_2MB-5MB_mean_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . 'gt_2MB-5MB_mean_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/gt_2MB-5MB_median_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . 'gt_2MB-5MB_median_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . 'gt_2MB-5MB_median_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . 'gt_2MB-5MB_median_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . 'gt_2MB-5MB_median_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . 'gt_2MB-5MB_median_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . 'gt_2MB-5MB_median_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . 'gt_2MB-5MB_median_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . 'gt_2MB-5MB_median_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/gt_5MB-10MB_mean_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . 'gt_5MB-10MB_mean_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . 'gt_5MB-10MB_mean_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . 'gt_5MB-10MB_mean_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . 'gt_5MB-10MB_mean_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . 'gt_5MB-10MB_mean_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . 'gt_5MB-10MB_mean_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . 'gt_5MB-10MB_mean_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . 'gt_5MB-10MB_mean_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8

####################################################################################################################################
# set key left 
set ylabel "Delay (ns)" font "Helvetica-Bold, 30"
set output 'projects/p3po/plots/vary_load/STAR/pfabric/datamining/pdfs/gt_5MB-10MB_median_end_to_end_delay_ns.pdf'
# set title 'geq\_1MB\_mean\_fct\_ms'
 
plot base_path . 'gt_5MB-10MB_median_end_to_end_delay_ns_PIFO.dat' using 2:3:4 with histogram title "PIFO" ls 1, \
     base_path . 'gt_5MB-10MB_median_end_to_end_delay_ns_P3PO.dat' using 2:3:4 with histogram title "P3PO" ls 2, \
     base_path . 'gt_5MB-10MB_median_end_to_end_delay_ns_PPIFO.dat' using 2:3:4 with histogram title "PPQA" ls 3, \
     base_path . 'gt_5MB-10MB_median_end_to_end_delay_ns_SIFTER.dat' using 2:3:4 with histogram title "SIFTER" ls 4, \
     base_path . 'gt_5MB-10MB_median_end_to_end_delay_ns_SPPIFO.dat' using 2:3:4 with histogram title "SPPIFO" ls 5, \
     base_path . 'gt_5MB-10MB_median_end_to_end_delay_ns_AIFO.dat' using 2:3:4 with histogram title "AIFO" ls 6, \
     base_path . 'gt_5MB-10MB_median_end_to_end_delay_ns_RIFO.dat' using 2:3:4 with histogram title "RIFO" ls 7, \
     base_path . 'gt_5MB-10MB_median_end_to_end_delay_ns_FIFO.dat' using 2:3:4 with histogram title "FIFO" ls 8
