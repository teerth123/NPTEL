# to build 
<!-- docker run --rm myapp-rpm -->
docker build -t myapp-rpm .


# to run 
docker run -it --rm myapp-rpm bash // this opens bash of the container
docker run -it --rm myapp-rpm bash
[root@7fba567d975c /]# ls /usr/local/bin
MyApp.class  run_myapp.sh
[root@7fba567d975c /]# /usr/local/bin/run_myapp.sh
This is my custom Java app being built into an RPM!
[root@7fba567d975c /]# exit


```markdown
# OSS helper: Java & C++ RPM Docker builds

This repository contains two example Docker projects that build RPM packages inside Docker:

- `11 Java RPM/` — builds a small Java app into an RPM and provides a runtime image.
- `12 C-CPP RPM/` — builds a small C++ app, packages it into an RPM, and provides a runtime image.

This README documents how to build and run the images, and how to troubleshoot the common Docker permission/socket error.

## Quick: build and run the Java RPM image

From the repo root or inside `11 Java RPM/`:

```bash
cd '/home/batman/Desktop/oss/11 Java RPM'
docker build -t myapp-rpm .
```

Run an interactive shell in the runtime image:

```bash
docker run -it --rm myapp-rpm bash
# inside container you can inspect /usr/local/bin
ls /usr/local/bin
# run the packaged app
/usr/local/bin/run_myapp.sh
```

Or run the packaged app directly (if the image CMD is set to run the app):

```bash
docker run --rm myapp-rpm /usr/local/bin/run_myapp.sh
```

## Build and run the C++ RPM image

From `12 C-CPP RPM/` (this repo includes the Dockerfile for the C++ RPM):

```bash
cd '/home/batman/Desktop/oss/12 C-CPP RPM'
docker build -t myapp-rpm .
docker run --rm -it myapp-rpm /usr/local/bin/run_myapp.sh
```

Notes about the C++ Dockerfile in this repo:
- The builder stage installs `gcc` and `gcc-c++` so `g++` is available to compile `a.cpp`.
- The spec file is generated in the Dockerfile and rpmbuild is run with `_topdir /root/rpmbuild` so the RPM is placed under `/root/rpmbuild/RPMS/...`.
- The builder stage copies any produced RPM to `/root/myapp.rpm` so the final stage can reliably COPY it.

## Docker socket / permission denied troubleshooting

You may see an error like:

```
ERROR: permission denied while trying to connect to the Docker daemon socket at unix:///var/run/docker.sock: Head "http://%2Fvar%2Frun%2Fdocker.sock/_ping": dial unix /var/run/docker.sock: connect: permission denied
```

This means the Docker CLI cannot talk to the Docker daemon because of socket permissions (or because the daemon is down). The socket is typically owned by `root:docker` and only root or members of the `docker` group can access it.

### Diagnose

Run these commands locally to check status and permissions:

```bash
# Docker service status
sudo systemctl status docker --no-pager

# Docker client/server info (may error if permission issue)
docker version
docker info

# Inspect the socket
ls -l /var/run/docker.sock

# Check your groups
id -nG
groups
```

If `ls -l /var/run/docker.sock` shows `root:docker` and your user is not in `docker`, that's the cause.

### Confirm it's a permission issue

```bash
# If this succeeds, daemon is running and it's a permission issue
sudo docker ps
```

If `sudo docker ps` works but `docker ps` (without sudo) fails, add your user to the `docker` group.

### Recommended fix (add user to docker group)

```bash
sudo usermod -aG docker "$USER"
# Apply immediately in the current shell (alternative to logout/login)
newgrp docker
# Verify
docker ps
```

If that works, rerun your build:

```bash
cd '/home/batman/Desktop/oss/12 C-CPP RPM'
docker build -t myapp-rpm .
```

If `newgrp docker` doesn't take effect, log out and log back in or reboot.

### Immediate workaround (not recommended long term)

Run the build with sudo:

```bash
sudo docker build -t myapp-rpm .
sudo docker run --rm myapp-rpm
```

### If the daemon is stopped or failing

```bash
sudo systemctl restart docker
sudo systemctl enable --now docker
sudo journalctl -u docker --no-pager -n 200
```

If Docker was installed via `snap`:

```bash
sudo snap restart docker
```

### Rootless Docker, Podman or WSL2 notes

- Rootless Docker uses a per-user socket and different startup; check `systemctl --user status docker` and the rootless docs.
- On systems using Podman, you can install `podman-docker` to get a Docker-compatible socket/CLI shim.
- On WSL2/Windows you must have Docker Desktop running with WSL integration enabled.

### Quick (unsafe) socket permission tweak

```bash
# makes socket belong to docker group with 660 perms
sudo chown root:docker /var/run/docker.sock
sudo chmod 660 /var/run/docker.sock

# OR (unsafe) allow everyone (not recommended):
sudo chmod 666 /var/run/docker.sock
```

Only use the chmod 666 hack for short debugging; prefer adding your user to `docker`.

## Common build troubleshooting hints

- If you see `g++: command not found` in the C++ build stage, ensure `gcc-c++` is installed in the builder stage (the `12 C-CPP RPM/Dockerfile` in this repo already installs it).
- If `rpmbuild` complains about an invalid spec tag, ensure the spec uses valid tags (Name, Version, Release, Summary, License, Source0, BuildArch, %description, %prep, %build, %install, %files, %changelog).
- If the final stage COPY fails because the rpm filename contains distro tags (e.g. `-el7`), the `12 C-CPP RPM/Dockerfile` copies the produced rpm to `/root/myapp.rpm` in the builder stage so the final stage can COPY that stable path.

## Example build & test sequence (C++ RPM)

```bash
cd '/home/batman/Desktop/oss/12 C-CPP RPM'
docker build -t myapp-rpm .
docker run --rm -it myapp-rpm /usr/local/bin/run_myapp.sh
```

## Security note

Members of the `docker` group have effectively root access on the host through the Docker API. Only add trusted users to the group.

---

If you want, I can:

- Attempt to run the `docker build` for you here (I will need Docker socket access — you may prefer to run locally), or
- Walk through the outputs if you paste the failing build output or `ls -l /var/run/docker.sock` and `id` outputs.

Feel free to ask me to add specific commands or examples to this README.
```