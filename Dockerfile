FROM eclipse-temurin:8-jdk

ENV DEBIAN_FRONTEND=noninteractive

WORKDIR /netbench/java-code

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        maven \
        python3 \
        python3-numpy \
        nano \
    && rm -rf /var/lib/apt/lists/*

COPY . /netbench

RUN mvn clean compile assembly:single

ENTRYPOINT ["/bin/bash"]


