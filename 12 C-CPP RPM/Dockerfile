# ==========================
# Stage 1: Build the RPM
# ==========================
FROM centos:7 AS builder

# Fix CentOS repo URLs (CentOS 7 moved to vault)
RUN sed -i 's|^mirrorlist=|#mirrorlist=|g' /etc/yum.repos.d/CentOS-* && \
    sed -i 's|^#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' /etc/yum.repos.d/CentOS-*

# Install C/C++ and RPM build tools
# Add gcc-c++ so g++ is available for compiling the C++ source
RUN yum -y install gcc gcc-c++ rpm-build && \
    yum clean all

# Create RPM build structure
RUN mkdir -p /root/rpmbuild/{BUILD,RPMS,SOURCES,SPECS,SRPMS}

# Copy your C++ source
COPY a.cpp /root/rpmbuild/SOURCES/

# Compile the C++ source and place the binary in SOURCES so the RPM builder can pick it up
RUN g++ -o /root/rpmbuild/SOURCES/a /root/rpmbuild/SOURCES/a.cpp

# Create run script
RUN echo -e '#!/bin/bash\n/usr/local/bin/a' > /root/rpmbuild/SOURCES/run_myapp.sh && \
    chmod +x /root/rpmbuild/SOURCES/run_myapp.sh
    
# Create RPM spec file (valid tags and install the compiled binary and run script)
RUN echo "Name: myapp" > /root/rpmbuild/SPECS/myapp.spec && \
    echo "Version: 1.0" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "Release: 1%{?dist}" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "Summary: A small C++ app packaged as an RPM" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "License: MIT" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "Source0: a.cpp" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "BuildArch: x86_64" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "%description" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "A custom C++ app packaged as an RPM using Docker." >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "%prep" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "# Nothing to unpack" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "%build" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "# Already compiled in builder stage" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "%install" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "mkdir -p %{buildroot}/usr/local/bin" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "cp /root/rpmbuild/SOURCES/a %{buildroot}/usr/local/bin/" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "cp /root/rpmbuild/SOURCES/run_myapp.sh %{buildroot}/usr/local/bin/" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "%files" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "/usr/local/bin/a" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "/usr/local/bin/run_myapp.sh" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "%changelog" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "* $(date '+%a %b %d %Y') Packager <packager@example.com> - 1.0-1" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "- Initial release of myapp RPM package" >> /root/rpmbuild/SPECS/myapp.spec

# Build the RPM (force rpmbuild topdir so output lands under /root/rpmbuild/RPMS/...)
RUN rpmbuild --define "_topdir /root/rpmbuild" -ba /root/rpmbuild/SPECS/myapp.spec && \
    # copy any produced RPM to a fixed location so the final stage can reliably COPY it
    /bin/sh -c 'cp /root/rpmbuild/RPMS/*/*.rpm /root/myapp.rpm'

# ==========================
# Stage 2: Runtime container
# ==========================
FROM centos:7

# Fix CentOS repo URLs again
RUN sed -i 's|^mirrorlist=|#mirrorlist=|g' /etc/yum.repos.d/CentOS-* && \
    sed -i 's|^#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' /etc/yum.repos.d/CentOS-*

# Install Java runtime
RUN yum -y install java-1.8.0-openjdk && \
    yum clean all

# Copy the built RPM from the builder stage (use the fixed path created in the builder stage)
COPY --from=builder /root/myapp.rpm /tmp/myapp.rpm

# Install the RPM
RUN yum -y localinstall /tmp/myapp.rpm

# Default command: run the Java app
CMD ["/usr/local/bin/run_myapp.sh"]
