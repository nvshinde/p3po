#!/bin/bash

# datamining
python3 projects/p3po/plots/microbenchmark/comparisons/n3/wfq/datamining/analyze-comps.py
gnuplot projects/p3po/plots/microbenchmark/comparisons/n3/wfq/datamining/*/plot.gnuplot
