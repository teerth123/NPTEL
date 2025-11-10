# ==========================
# Stage 1: Build the RPM
# ==========================
FROM centos:7 AS builder

# Fix CentOS repo URLs (CentOS 7 moved to vault)
RUN sed -i 's|^mirrorlist=|#mirrorlist=|g' /etc/yum.repos.d/CentOS-* && \
    sed -i 's|^#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' /etc/yum.repos.d/CentOS-*

# Install Java and RPM build tools
RUN yum -y install java-1.8.0-openjdk-devel rpm-build && \
    yum clean all

# Create RPM build structure
RUN mkdir -p /root/rpmbuild/{BUILD,RPMS,SOURCES,SPECS,SRPMS}

# Copy your Java source
COPY MyApp.java /root/rpmbuild/SOURCES/

# Compile the Java source
RUN javac /root/rpmbuild/SOURCES/MyApp.java

# Create run script
RUN echo -e '#!/bin/bash\njava -cp /usr/local/bin MyApp' > /root/rpmbuild/SOURCES/run_myapp.sh && \
    chmod +x /root/rpmbuild/SOURCES/run_myapp.sh

# Create RPM spec file
RUN echo "Name: myapp" > /root/rpmbuild/SPECS/myapp.spec && \
    echo "Version: 1.0" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "Release: 1" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "Summary: Custom Java Application RPM" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "License: MIT" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "Source: MyApp.java" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "%description" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "A custom Java app packaged as an RPM using Docker." >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "%prep" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "# Nothing to unpack" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "%build" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "# Already compiled" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "%install" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "mkdir -p %{buildroot}/usr/local/bin" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "cp /root/rpmbuild/SOURCES/MyApp.class %{buildroot}/usr/local/bin/" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "cp /root/rpmbuild/SOURCES/run_myapp.sh %{buildroot}/usr/local/bin/" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "%files" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "/usr/local/bin/MyApp.class" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "/usr/local/bin/run_myapp.sh" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "%changelog" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "* Sat Nov 09 2024 Teerth Kulkarni <teerth@example.com> - 1.0-1" >> /root/rpmbuild/SPECS/myapp.spec && \
    echo "- Initial release of myapp RPM package" >> /root/rpmbuild/SPECS/myapp.spec

# Build the RPM
RUN rpmbuild -ba /root/rpmbuild/SPECS/myapp.spec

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

# Copy the built RPM from the builder stage
COPY --from=builder /root/rpmbuild/RPMS/x86_64/myapp-1.0-1.x86_64.rpm /tmp/myapp.rpm

# Install the RPM
RUN yum -y localinstall /tmp/myapp.rpm

# Default command: run the Java app
CMD ["/usr/local/bin/run_myapp.sh"]
