#!/bin/bash
# mvn clean compile assembly:single

for i in {1..30}
do
    SEED_VAL=$((RANDOM % 90000 + 10000))
    export SEED_VAL
  
    echo "Run $i with SEED_VAL=$SEED_VAL"
    python3 projects/p3po/runs/change_seed.py projects/p3po/runs/vary_load/STAR/pfabric/datamining

    # 10 % load
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/10/PIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/10/P3PO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/10/PPIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/10/SIFTER.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/10/SPPIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/10/AIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/10/RIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/10/FIFO.properties

    # 30 % load
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/30/PIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/30/P3PO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/30/PPIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/30/SIFTER.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/30/SPPIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/30/AIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/30/RIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/30/FIFO.properties

    # 50 % load
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/50/PIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/50/P3PO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/50/PPIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/50/SIFTER.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/50/SPPIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/50/AIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/50/RIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/50/FIFO.properties

    # 70 % load
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/70/PIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/70/P3PO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/70/PPIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/70/SIFTER.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/70/SPPIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/70/AIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/70/RIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/70/FIFO.properties

    # 90 % load
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/90/PIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/90/P3PO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/90/PPIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/90/SIFTER.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/90/SPPIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/90/AIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/90/RIFO.properties
    java -jar -ea NetBench.jar projects/p3po/runs/vary_load/STAR/pfabric/datamining/90/FIFO.properties
done