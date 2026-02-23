#!/bin/bash

for i in {1..30}
do
    SEED_VAL=$((RANDOM % 90000 + 10000))
    export SEED_VAL
  
    echo "Run $i with SEED_VAL=$SEED_VAL"
    python3 projects/p3po/runs/change_seed.py projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/

    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/10/P3PO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/10/PIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/10/PPIFO.properties

    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/30/P3PO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/30/PIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/30/PPIFO.properties

    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/50/P3PO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/50/PIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/50/PPIFO.properties

    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/70/P3PO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/70/PIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/70/PPIFO.properties

    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/90/P3PO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/90/PIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/comparisons/n3/wfq/datamining/90/PPIFO.properties
done
