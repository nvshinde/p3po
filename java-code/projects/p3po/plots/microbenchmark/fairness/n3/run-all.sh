#!/bin/bash

python3 projects/p3po/plots/microbenchmark/fairness/n3/analyze_througput.py

python3 projects/p3po/plots/microbenchmark/fairness/n3/PIFO/jains-fairness.py
gnuplot projects/p3po/plots/microbenchmark/fairness/n3/PIFO/plot-jfi.gnuplot

python3 projects/p3po/plots/microbenchmark/fairness/n3/AIFO/jains-fairness.py
gnuplot projects/p3po/plots/microbenchmark/fairness/n3/AIFO/plot-jfi.gnuplot

python3 projects/p3po/plots/microbenchmark/fairness/n3/RIFO/jains-fairness.py
gnuplot projects/p3po/plots/microbenchmark/fairness/n3/RIFO/plot-jfi.gnuplot

python3 projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/jains-fairness.py
gnuplot projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO/plot-jfi.gnuplot

python3 projects/p3po/plots/microbenchmark/fairness/n3/FIFO/jains-fairness.py
gnuplot projects/p3po/plots/microbenchmark/fairness/n3/FIFO/plot-jfi.gnuplot

python3 projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/jains-fairness.py
gnuplot projects/p3po/plots/microbenchmark/fairness/n3/SIFTER/plot-jfi.gnuplot

python3 projects/p3po/plots/microbenchmark/fairness/n3/P3PO/jains-fairness.py
gnuplot projects/p3po/plots/microbenchmark/fairness/n3/P3PO/plot-jfi.gnuplot

python3 projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/jains-fairness.py
gnuplot projects/p3po/plots/microbenchmark/fairness/n3/PPIFO/plot-jfi.gnuplot

gnuplot projects/p3po/plots/microbenchmark/fairness/n3/plot-jfi-multi.gnuplot
gnuplot projects/p3po/plots/microbenchmark/fairness/n3/plot-flow-convergence.gnuplot

