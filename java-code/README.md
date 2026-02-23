
# P3PO and PPQA

## How to build and run

#### 1. Software dependencies

* **Java 8:** Version 8 of Java; both Oracle JDK and OpenJDK are supported and produce under that same seed deterministic results. Additionally the project uses the **Apache Maven** software project management and comprehension tool (version 3+).

* **Python 3:** Recent version of Python 3 for analysis; be sure you can globally run `python3 <script.py>`. Packge required: matplotlib. You can install them via pip.

#### 2. Building

Build the executable `NetBench.jar` by using the following maven command:
```
mvn clean compile assembly:single
```

#### 3. Running

1. You can execute a demo run by using the following command:
    ```
   cd P3PO\java-code\
   java -jar -ea NetBench.jar [.properties filename]
    ``` 
   where `.properties filename` is the simulation you want to run, for example: `projects/p3po/runs/microbenchmark/fairness/n3/PIFO.properties`. There are run files with names `run-*`, that will run simulations as per their names. 

2. After running the experiments, the log files are saved in the `projects/p3po/outputs` folder. The experiments are set to run for 30 repetitions, which take very long time. You can change the repetitions to atleast 2 times in the `run-*` files by changing the for loop. 

3. There are `run-all.sh` files in subfolders that will perform the analysis and output plots which should be run from the base directory i.e. `java-code` 
   ```
      cd P3PO\java-code\
      ./projects/p3po/plots/microbenchmark/comparisons/n3/wfq/run-all.sh
   ```
   Each folder has a `run-all.sh` file that runs analysis and plots for that sub-folder only. This provides granularity to run analysis on a specific folder. Traverse deep into a folder if you want to perform isolated analysis for that simulation.

4. The plots are stored in `projects/p3po/plots/`, which appropriately named folders. Each plot is available in a different sub-directory. 

#### 4. Example

Plotting number of packet comparisons for Linear topology with WFQ and datamining workload.

1. Build the executable `NetBench.jar` by using the following maven command in the directory you have the code: `mvn clean compile assembly:single`

2. Execute those simulations by using the following command:
```
   $ cd P3PO/java-code
   $ ./run-microbench-packet-comps-n3-wfq-dm.sh
   $ ./projects/p3po/plots/microbenchmark/comparisons/n3/wfq/datamining/run-all.sh
```
   The run file will multiple `.properties` files for different schedulers and loads.

3. Look into folder `projects/p3po/outputs/` to find the raw log files for this simulations run.

4. Look into folder `projects/p3po/plots/microbenchmark/comparisons/n3/wfq/datamining/*`, which  contains the analysis of those log files and data for generating the plots.

#### 5. Running time and storage

The running time of the experiments depends on the machine you use and can vary a lot for each run. Reduce the number of repetitions to reduce the runtime. The runtime can go into weeks.

A docker file is provided in the P3PO directory to containerize the runs. After building the docker image, you can run the docker image and attach to it. Te same commands as above can be used.

The storage required to store all the outputs is in order of hundreds of GBs.

## Software structure

There are three sub-packages in [*netbench*](https://github.com/nsg-ethz/sp-pifo): (a) core, containing core functionality, (b) ext (extension), which contains functionality implemented and quite thoroughly tested, and (c) xpt (experimental), which contains functionality not yet as thoroughly tested but reasonably vetted and assumed to be correct for the usecase it was written for.

The framework is written based on five core components:
1. **Network device**: abstraction of a node, can be a server (has a transport layer) or merely function as switch (no transport layer);
2. **Transport layer**: maintains the sockets for each of the flows that are started at the network device and for which it is the destination;
3. **Intermediary**: placed between the network device and transport layer, is able to modify each packet before arriving at the transport layer and after leaving the transport layer;
4. **Link**: quantifies the capabilities of the physical link, which the output port respects;
5. **Output port**: models output ports and their queueing behavior.

Look into `ch.ethz.systems.netbench.ext.demo` for an impression how to extend the framework.  If you've written an extension, it is necessary to add it in its respective selector in `ch.ethz.systems.netbench.run`. If you've added new properties, be sure to add them in the `ch.ethz.systems.netbench.config.BaseAllowedProperties` class.

More information about the framework can be found in the thesis located at [https://www.research-collection.ethz.ch/handle/20.500.11850/156350](https://www.research-collection.ethz.ch/handle/20.500.11850/156350) (section 4.2: NetBench: Discrete Packet Simulator).

---

## Remarks

#### General remarks about structure

1. Make sure you understand and ran through the Getting Started section above.

2. All the generated files by P3PO and PPQA are placed within the `./projects/p3po` folder and you can check it for further details.

* **Run configurations**:  To run each experiment, you need to have a configuration file that specifies the settings for that run. Each run's configuration files are in the `./projects/p3po/runs` directory.

* **Output simulations**: The output of the runs are written to the `./projects/p3po/outputs` folder. This directory is useful when you want to run experiments for one of the algorithms and check its impact on the performance.

* **Result analysis**: The scripts used to analyze the simulation results and to generate the paper plots, are placed in the `./projects/p3po/plots` folder, under the same organizational structure.

#### Extensions to the original [NetBench](https://github.com/ndal-eth/netbench) and [RIFO](https://github.com/mostafaei/RIFO)

We utilize RIFO's extensions to the original NetBench simulator. Details about those extensions in the following lines.

* **Output ports and transport layers**: They can be found within the *xpt (experimental)* sub-package in the main source code of the simulator (i.e., `src.main.java.ch.ethz.systems.netbench.xpt`). In particular:

   * `xpt/rifo/ports` contains the implementations of the scheduling algorithms used on our simulations (e.g., PIFO, SP-PIFO, AIFO, and RIFO). These algorithms are not available in the original version of NetBench.
   * `core/config/exceptions/BaseAllowedProperties` and `core/config/run/traffic/InfrastructureSelector` contain the configuration parameters which are required to use those output ports and transport layers. 

