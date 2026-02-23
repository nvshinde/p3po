#!/bin/bash

python3 projects/p3po/plots/vary_load/STAR/pfabric/datamining/_analyze-delay-f2.py
python3 projects/p3po/plots/vary_load/STAR/pfabric/datamining/_analyze-fct-f2.py
python3 projects/p3po/plots/vary_load/STAR/pfabric/datamining/_analyze-throughput-f2.py
gnuplot python3 projects/p3po/plots/vary_load/STAR/pfabric/datamining/format2/plot*

python3 projects/p3po/plots/vary_load/STAR/pfabric/websearch/_analyze-delay-f2.py
python3 projects/p3po/plots/vary_load/STAR/pfabric/websearch/_analyze-fct-f2.py
python3 projects/p3po/plots/vary_load/STAR/pfabric/websearch/_analyze-throughput-f2.py
gnuplot python3 projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/plot*