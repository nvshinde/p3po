#!/bin/bash

java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/fairness/n3/PIFO.properties
java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/fairness/n3/AIFO.properties
java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/fairness/n3/RIFO.properties
java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/fairness/n3/SPPIFO.properties
java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/fairness/n3/SIFTER.properties
java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/fairness/n3/FIFO.properties
java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/fairness/n3/P3PO.properties
java -jar -ea NetBench.jar projects/p3po/runs/microbenchmark/fairness/n3/PPIFO.properties

./projects/p3po/plots/microbenchmark/fairness/n3/run-all.sh