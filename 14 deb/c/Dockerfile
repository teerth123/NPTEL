# Multi-stage Dockerfile: Build a C app and package it into a .deb
# Builder stage compiles the C source and creates the Debian package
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

# Copy the C source
COPY app.c /root/debbuild/

# Compile the C source
RUN gcc -O2 -o capp app.c

# Prepare Debian package layout
RUN mkdir -p pkg/DEBIAN pkg/usr/local/bin && \
    cp capp pkg/usr/local/bin/ && \
    chmod 0755 pkg/usr/local/bin/capp

# Create control file with package metadata
RUN mkdir -p pkg/DEBIAN && \
    printf '%s\n' \
      "Package: capp" \
      "Version: 1.0-1" \
      "Section: utils" \
      "Priority: optional" \
      "Architecture: amd64" \
      "Maintainer: Teerth Kulkarni <teerth@example.com>" \
      "Description: A simple C application packaged as a .deb" \
    > pkg/DEBIAN/control

# Build the .deb
RUN dpkg-deb --build pkg && mv pkg.deb /root/capp-1.0-1_amd64.deb


# ==========================
# Stage: runtime image
# ==========================
FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

# Minimal runtime dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Copy the built .deb from the builder stage
COPY --from=builder /root/capp-1.0-1_amd64.deb /tmp/capp.deb

# Install the package
RUN dpkg -i /tmp/capp.deb && rm -f /tmp/capp.deb

# Default command: run the packaged C app
CMD ["/usr/local/bin/capp"]
