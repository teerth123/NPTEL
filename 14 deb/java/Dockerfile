# Multi-stage Dockerfile: Build a Java app and package it into a .deb
# Builder stage compiles the Java source and creates the Debian package
# Runtime stage installs the .deb and the Java runtime, then runs the app

FROM ubuntu:20.04 AS builder

ENV DEBIAN_FRONTEND=noninteractive

# Install JDK and dpkg for building
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        openjdk-11-jdk-headless \
        dpkg \
        ca-certificates && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /root/debbuild

# Copy the Java source
COPY App.java /root/debbuild/

# Compile the Java source
RUN javac App.java

# Create a wrapper script to run the Java app
RUN { echo '#!/bin/bash'; \
      echo 'cd /usr/local/share/javaapp'; \
      echo 'java App'; \
    } > run_javaapp.sh && \
    chmod 0755 run_javaapp.sh

# Prepare Debian package layout
RUN mkdir -p pkg/DEBIAN pkg/usr/local/bin pkg/usr/local/share/javaapp && \
    cp App.class pkg/usr/local/share/javaapp/ && \
    cp run_javaapp.sh pkg/usr/local/bin/ && \
    chmod 0755 pkg/usr/local/bin/run_javaapp.sh

# Create control file with package metadata
RUN mkdir -p pkg/DEBIAN && \
    printf '%s\n' \
      "Package: javaapp" \
      "Version: 1.0-1" \
      "Section: utils" \
      "Priority: optional" \
      "Architecture: amd64" \
      "Depends: default-jre-headless | openjdk-11-jre-headless" \
      "Maintainer: Teerth Kulkarni <teerth@example.com>" \
      "Description: A simple Java application packaged as a .deb" \
    > pkg/DEBIAN/control

# Build the .deb
RUN dpkg-deb --build pkg && mv pkg.deb /root/javaapp-1.0-1_amd64.deb


# ==========================
# Stage: runtime image
# ==========================
FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

# Install Java runtime (JRE)
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        openjdk-11-jre-headless \
        ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Copy the built .deb from the builder stage
COPY --from=builder /root/javaapp-1.0-1_amd64.deb /tmp/javaapp.deb

# Install the package
RUN dpkg -i /tmp/javaapp.deb && rm -f /tmp/javaapp.deb

# Default command: run the packaged Java app
CMD ["/usr/local/bin/run_javaapp.sh"]
