# Multi-stage Dockerfile: Build a C++ app and package it into a .deb
# Builder stage compiles the C++ source and creates the Debian package
# Runtime stage installs the .deb and runs the app

FROM ubuntu:20.04 AS builder

ENV DEBIAN_FRONTEND=noninteractive

# Install build tools and dpkg for packaging
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential \
        dpkg \
        ca-certificates && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /root/debbuild

# Copy the C++ source
COPY app.cpp /root/debbuild/

# Compile the C++ source
RUN g++ -O2 -o cppapp app.cpp

# Prepare Debian package layout
RUN mkdir -p pkg/DEBIAN pkg/usr/local/bin && \
    cp cppapp pkg/usr/local/bin/ && \
    chmod 0755 pkg/usr/local/bin/cppapp

# Create control file with package metadata
RUN mkdir -p pkg/DEBIAN && \
    printf '%s\n' \
      "Package: cppapp" \
      "Version: 1.0-1" \
      "Section: utils" \
      "Priority: optional" \
      "Architecture: amd64" \
      "Maintainer: Teerth Kulkarni <teerth@example.com>" \
      "Description: A simple C++ application packaged as a .deb" \
    > pkg/DEBIAN/control

# Build the .deb
RUN dpkg-deb --build pkg && mv pkg.deb /root/cppapp-1.0-1_amd64.deb


# ==========================
# Stage: runtime image
# ==========================
FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

# Minimal runtime dependencies (C++ runtime libs should be present in base ubuntu)
RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates libstdc++6 && \
    rm -rf /var/lib/apt/lists/*

# Copy the built .deb from the builder stage
COPY --from=builder /root/cppapp-1.0-1_amd64.deb /tmp/cppapp.deb

# Install the package
RUN dpkg -i /tmp/cppapp.deb && rm -f /tmp/cppapp.deb

# Default command: run the packaged C++ app
CMD ["/usr/local/bin/cppapp"]
