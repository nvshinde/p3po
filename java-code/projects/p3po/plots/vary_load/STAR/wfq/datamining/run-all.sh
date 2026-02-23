#!/bin/bash

python3 projects/p3po/plots/vary_load/STAR/wfq/datamining/_analyze-delay-f2.py
python3 projects/p3po/plots/vary_load/STAR/wfq/datamining/_analyze-fct-f2.py
python3 projects/p3po/plots/vary_load/STAR/wfq/datamining/_analyze-throughput-f2.py
gnuplot python3 projects/p3po/plots/vary_load/STAR/wfq/datamining/format2/plot*
