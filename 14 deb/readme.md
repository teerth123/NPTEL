# 14 deb - C, C++, and Java Debian Packages

This folder contains three subdirectories, each with a simple application and a `Dockerfile` to build it into a `.deb` package.

## Structure

```
14 deb/
├── c/
│   ├── app.c
│   └── Dockerfile
├── cpp/
│   ├── app.cpp
│   └── Dockerfile
├── java/
│   ├── App.java
│   └── Dockerfile
└── readme.md (this file)
```

Each subdirectory has its own `Dockerfile` so you can use the standard Docker commands without the `-f` flag.

---

## Build and run

### C application

```bash
cd '/home/batman/Desktop/oss/14 deb/c'
docker build -t myapp-deb .
docker run --rm myapp-deb
```

**Interactive bash:**
```bash
docker run -it --rm myapp-deb bash
# inside container:
/usr/local/bin/capp
```

**Installed location:** `/usr/local/bin/capp`

---

### C++ application

```bash
cd '/home/batman/Desktop/oss/14 deb/cpp'
docker build -t myapp-deb .
docker run --rm myapp-deb
```

**Interactive bash:**
```bash
docker run -it --rm myapp-deb bash
# inside container:
/usr/local/bin/cppapp
```

**Installed location:** `/usr/local/bin/cppapp`

---

### Java application

```bash
cd '/home/batman/Desktop/oss/14 deb/java'
docker build -t myapp-deb .
docker run --rm myapp-deb
```

**Interactive bash:**
```bash
docker run -it --rm myapp-deb bash
# inside container:
/usr/local/bin/run_javaapp.sh
```

**Installed locations:**
- `/usr/local/share/javaapp/App.class` — compiled Java class
- `/usr/local/bin/run_javaapp.sh` — wrapper script

---

## Build all at once (from parent folder)

From the `14 deb` directory:

```bash
cd '/home/batman/Desktop/oss/14 deb'

# C
cd c && docker build -t capp-deb . && cd ..

# C++
cd cpp && docker build -t cppapp-deb . && cd ..

# Java
cd java && docker build -t javaapp-deb . && cd ..
```

Run all:
```bash
docker run --rm capp-deb
docker run --rm cppapp-deb
docker run --rm javaapp-deb
```

**Expected output:**
```
Hello from C app - Teerth Kulkarni (22610070)
Hello from C++ app - Teerth Kulkarni (22610070)
Hello from Java app - Teerth Kulkarni (22610070)
```

---

## Package details

### C package (`capp`)
- **Binary:** `/usr/local/bin/capp`
- **Package name:** `capp`
- **Version:** `1.0-1`
- **Architecture:** `amd64`

### C++ package (`cppapp`)
- **Binary:** `/usr/local/bin/cppapp`
- **Package name:** `cppapp`
- **Version:** `1.0-1`
- **Architecture:** `amd64`
- **Runtime dependency:** `libstdc++6`

### Java package (`javaapp`)
- **Class file:** `/usr/local/share/javaapp/App.class`
- **Wrapper script:** `/usr/local/bin/run_javaapp.sh`
- **Package name:** `javaapp`
- **Version:** `1.0-1`
- **Architecture:** `amd64`
- **Depends:** `default-jre-headless | openjdk-11-jre-headless`

---

## Extract .deb packages

If you want to extract the `.deb` files for offline installation:

**C app:**
```bash
cd '/home/batman/Desktop/oss/14 deb/c'
docker build --target builder -t capp-deb-builder .
docker create --name temp-c capp-deb-builder
docker cp temp-c:/root/capp-1.0-1_amd64.deb ./capp.deb
docker rm temp-c
```

**C++ app:**
```bash
cd '/home/batman/Desktop/oss/14 deb/cpp'
docker build --target builder -t cppapp-deb-builder .
docker create --name temp-cpp cppapp-deb-builder
docker cp temp-cpp:/root/cppapp-1.0-1_amd64.deb ./cppapp.deb
docker rm temp-cpp
```

**Java app:**
```bash
cd '/home/batman/Desktop/oss/14 deb/java'
docker build --target builder -t javaapp-deb-builder .
docker create --name temp-java javaapp-deb-builder
docker cp temp-java:/root/javaapp-1.0-1_amd64.deb ./javaapp.deb
docker rm temp-java
```

Then install on another Ubuntu/Debian machine:
```bash
sudo dpkg -i capp.deb
sudo dpkg -i cppapp.deb
# Java requires JRE:
sudo apt-get install -y openjdk-11-jre-headless
sudo dpkg -i javaapp.deb
```

---

## Troubleshooting

### Docker socket permission denied

If you see:
```
ERROR: permission denied while trying to connect to the Docker daemon socket
```

**Fix (add user to docker group):**
```bash
sudo usermod -aG docker "$USER"
newgrp docker
```

Or run with sudo:
```bash
sudo docker build -t myapp-deb .
```

See `11 Java RPM/readme.md` or `13 Deb package/readme.md` for full troubleshooting.

### Build fails with missing dependencies

Ensure your Docker daemon is running:
```bash
sudo systemctl status docker
sudo systemctl restart docker
```

---

## Customization

### Change package metadata

Edit the `printf` block in each `Dockerfile`'s builder stage that creates `pkg/DEBIAN/control`:

```dockerfile
RUN mkdir -p pkg/DEBIAN && \
    printf '%s\n' \
      "Package: myapp" \
      "Version: 2.0-1" \
      "Section: utils" \
      "Priority: optional" \
      "Architecture: amd64" \
      "Maintainer: Your Name <your@email.com>" \
      "Description: Your custom description" \
    > pkg/DEBIAN/control
```

### Add dependencies to Java package

The Java Dockerfile already specifies:
```
Depends: default-jre-headless | openjdk-11-jre-headless
```

If you need other dependencies, add them to the `Depends:` line in the control file.

---

## Security note

- `.deb` packages can be installed on any compatible Debian/Ubuntu machine.
- Members of the `docker` group have effectively root access. Only add trusted users.

---

Questions? Need changes? Let me know!
