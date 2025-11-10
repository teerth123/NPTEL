# Debian Package Build - Python App

This folder contains a multi-stage Dockerfile that packages a Python script (`a.py`) into a `.deb` file and produces a minimal runtime image.

## What it does

- **Builder stage**: Copies your `a.py`, creates a Debian package layout, builds a `.deb` using `dpkg-deb`
- **Runtime stage**: Installs the `.deb` and provides a Python3 runtime to execute your script

## Quick start

### Build the image

```bash
cd '/home/batman/Desktop/oss/13 Deb package'
docker build -t myapp-deb .
```

If you see a Docker socket permission error, see the [Troubleshooting](#troubleshooting-docker-permissions) section below.

### Run the packaged app (default)

```bash
docker run -it --rm myapp-deb
```

This runs `/usr/local/bin/myapp` (the wrapper that executes your `a.py`). The `-it` flags give you an interactive terminal if your script uses `input()` or expects a TTY.

### Run with bash (interactive shell)

```bash
docker run -it --rm myapp-deb bash
```

Once inside the container:

```bash
# list installed files
ls -lh /usr/local/bin/
# you'll see:
#   a.py       - your original Python script
#   myapp      - wrapper that runs a.py

# run the packaged app
/usr/local/bin/myapp

# or run the script directly with python3
python3 /usr/local/bin/a.py
```

### Verify what's installed

```bash
# list packaged files
docker run --rm myapp-deb ls -lh /usr/local/bin/

# check the .deb metadata (run from inside container)
docker run --rm myapp-deb dpkg -l | grep myapp
```

## Package structure

The `.deb` installs:

- `/usr/local/bin/a.py` — your Python script
- `/usr/local/bin/myapp` — a small wrapper (shebang `#!/usr/bin/env python3`) that executes `a.py` with `__name__` set to `__main__`

## How the build works

1. **Builder stage** (Ubuntu 20.04):
   - Installs `dpkg`, `build-essential`, and other build tools
   - Copies `a.py` from the build context (must be next to the Dockerfile)
   - Creates a Debian package layout under `pkg/`:
     - `pkg/DEBIAN/control` — package metadata
     - `pkg/usr/local/bin/a.py` — your script
     - `pkg/usr/local/bin/myapp` — wrapper
   - Runs `dpkg-deb --build pkg` to produce `/root/myapp-1.0-1_amd64.deb`

2. **Runtime stage** (Ubuntu 20.04):
   - Installs `python3` and minimal dependencies
   - Copies the `.deb` from the builder
   - Installs the package with `dpkg -i`
   - Sets `CMD ["/usr/local/bin/myapp"]` so the container runs your script by default

## Advanced usage

### Run a specific command in the container

```bash
# run the app and exit
docker run --rm myapp-deb /usr/local/bin/myapp

# or run with arguments (if your script accepts them)
docker run --rm myapp-deb /usr/local/bin/myapp arg1 arg2

# run Python REPL after executing the script
docker run -it --rm myapp-deb python3 -i /usr/local/bin/a.py
```

### Extract the .deb from the image

```bash
# create a temporary container and copy the .deb out
docker create --name temp-deb myapp-deb
docker cp temp-deb:/tmp/myapp.deb ./myapp-extracted.deb
docker rm temp-deb

# or build just the builder stage and copy from there
docker build --target builder -t myapp-deb-builder .
docker create --name temp-builder myapp-deb-builder
docker cp temp-builder:/root/myapp-1.0-1_amd64.deb ./myapp.deb
docker rm temp-builder
```

### Install the .deb on another Ubuntu/Debian machine

1. Copy the `.deb` to the target machine (USB, scp, etc.)
2. Install:

```bash
sudo dpkg -i myapp-1.0-1_amd64.deb
# if dependencies are missing:
sudo apt-get install -f -y
```

3. Run:

```bash
/usr/local/bin/myapp
# or
python3 /usr/local/bin/a.py
```

**Note**: The target machine must have `python3` installed. If your script has dependencies (libraries), install them or package them into the `.deb` (add a `Depends:` line in the control file and bundle the packages).

## Troubleshooting Docker permissions

If you see:

```
ERROR: permission denied while trying to connect to the Docker daemon socket at unix:///var/run/docker.sock
```

This means your user can't access the Docker daemon. Fix it by:

### Option 1: Add user to docker group (recommended)

```bash
sudo usermod -aG docker "$USER"
# apply immediately in current shell (or log out/in)
newgrp docker
# verify
docker ps
```

Then rebuild:

```bash
docker build -t myapp-deb .
```

### Option 2: Run with sudo (temporary workaround)

```bash
sudo docker build -t myapp-deb .
sudo docker run -it --rm myapp-deb
```

### Option 3: Check if daemon is running

```bash
sudo systemctl status docker --no-pager
# if stopped:
sudo systemctl restart docker
sudo systemctl enable --now docker
```

### Option 4: Check socket permissions

```bash
ls -l /var/run/docker.sock
# should show: srw-rw---- root docker

# check your groups
id -nG
# if 'docker' is missing, add yourself (see Option 1)
```

## Common build errors

### `COPY failed: file not found: a.py`

- Ensure `a.py` is in the same directory as the Dockerfile:

```bash
ls -l '/home/batman/Desktop/oss/13 Deb package/a.py'
```

### `E: Unable to locate package dpkg-deb`

- Fixed in the current Dockerfile (installs `dpkg` instead of `dpkg-deb`)

### `Syntax error` or `unterminated heredoc`

- Fixed in the current Dockerfile (uses echo to create the wrapper, not heredocs)

## Customization

### Change package metadata

Edit the Dockerfile's `RUN` that creates `pkg/DEBIAN/control`:

```dockerfile
RUN mkdir -p pkg/DEBIAN && \
    printf '%s\n' \
      "Package: myapp" \
      "Version: 1.0-1" \
      "Section: utils" \
      "Priority: optional" \
      "Architecture: amd64" \
      "Maintainer: Your Name <your@email.com>" \
      "Description: Your custom description" \
    > pkg/DEBIAN/control
```

### Add Python dependencies

If your `a.py` needs extra packages:

**Option A**: Install in the runtime stage:

```dockerfile
RUN apt-get update && \
    apt-get install -y --no-install-recommends python3 python3-pip && \
    pip3 install requests flask && \
    rm -rf /var/lib/apt/lists/*
```

**Option B**: Use a `requirements.txt`:

1. Add `requirements.txt` next to `a.py`
2. Update Dockerfile:

```dockerfile
COPY requirements.txt /tmp/
RUN pip3 install --no-cache-dir -r /tmp/requirements.txt
```

### Run script with REPL after execution

Change the wrapper or CMD:

```dockerfile
CMD ["python3", "-i", "/usr/local/bin/a.py"]
```

## Security note

- Members of the `docker` group have effectively root access on the host. Only add trusted users.
- The `.deb` can be installed on any compatible Debian/Ubuntu machine without Docker.

---

## Example session

```bash
# build
cd '/home/batman/Desktop/oss/13 Deb package'
docker build -t myapp-deb .

# run (default: executes the app)
docker run -it --rm myapp-deb
# output: Hi from Teerth Kulkarni(22610070)

# run with bash
docker run -it --rm myapp-deb bash
# inside container:
root@abc123:/# ls /usr/local/bin/
a.py  myapp
root@abc123:/# /usr/local/bin/myapp
Hi from Teerth Kulkarni(22610070)
root@abc123:/# exit
```

## References

- [Debian Binary Package Building HOWTO](https://www.debian.org/doc/manuals/debian-faq/pkg-basics.en.html)
- [dpkg-deb man page](https://man7.org/linux/man-pages/man1/dpkg-deb.1.html)
- Docker socket permissions: see `11 Java RPM/readme.md` in this repo for full troubleshooting guide

---

Questions or need changes? Let me know!
