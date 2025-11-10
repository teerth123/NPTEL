# Multi-stage Dockerfile: build a small native binary and package it into a .deb,
# then produce a minimal runtime image that installs the .deb and runs the app.

FROM ubuntu:20.04 AS builder

ENV DEBIAN_FRONTEND=noninteractive

# Install build tools and dpkg (provides dpkg-deb) for packaging
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential \
        dpkg \
        ca-certificates \
        gzip && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /root/debbuild

# Use the user's existing Python script `a.py` (make sure it's present in this directory)
# Copy the script into the builder, make it executable, and package it into a .deb
COPY a.py /root/debbuild/a.py
RUN chmod 0755 /root/debbuild/a.py && sed -n '1p' /root/debbuild/a.py

# Prepare Debian package layout for the Python app
RUN mkdir -p pkg/DEBIAN pkg/usr/local/bin && \
    cp /root/debbuild/a.py pkg/usr/local/bin/a.py && \
    # create a small wrapper so the package binary is `/usr/local/bin/myapp`
    { echo '#!/usr/bin/env python3'; \
      echo 'import sys'; \
      echo ''; \
      echo "exec(open('/usr/local/bin/a.py').read(), {'__name__':'__main__'})"; \
    } > pkg/usr/local/bin/myapp && \
    chmod 0755 pkg/usr/local/bin/a.py pkg/usr/local/bin/myapp

# Create control file with basic metadata (avoid Docker heredoc parsing issues)
RUN mkdir -p pkg/DEBIAN && \
		printf '%s\n' \
			"Package: myapp" \
			"Version: 1.0-1" \  
			"Section: utils" \
			"Priority: optional" \
			"Architecture: amd64" \
			"Maintainer: Packager <packager@example.com>" \
			"Description: A tiny example native app packaged as a .deb" \
		> pkg/DEBIAN/control

# Set permissions and build the .deb
RUN chmod -R 0755 pkg && dpkg-deb --build pkg && mv pkg.deb /root/myapp-1.0-1_amd64.deb


# ==========================
# Stage: runtime image
# ==========================
FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

# Minimal runtime dependencies (ensure python3 is available)
RUN apt-get update && \
	apt-get install -y --no-install-recommends ca-certificates python3 && \
	rm -rf /var/lib/apt/lists/*

# Copy the built .deb from the builder stage
COPY --from=builder /root/myapp-1.0-1_amd64.deb /tmp/myapp.deb

# Install the package (use dpkg then fix deps if needed)
RUN dpkg -i /tmp/myapp.deb || (apt-get update && apt-get install -f -y && dpkg -i /tmp/myapp.deb) && \
	rm -f /tmp/myapp.deb

# Default command: run the packaged Python app interactively
# Run with `docker run -it --rm myapp-deb` to get stdin/tty connected.
CMD ["/usr/local/bin/myapp"]
