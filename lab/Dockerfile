# Lab image for the class activities in "Computer Security: The Foundations"
# (Krerk Piromsopa). One image covers Activities 2, 6, 6b, 7, 9, 11.
# Built amd64 so it matches the x86-64 activities (incl. the buffer-overflow
# challenge) even on Apple Silicon, via emulation.
#
#   docker build --platform linux/amd64 -t seccourse-lab:amd64 .
#   ./run-lab.sh
#
# Activity 11 needs ASLR off; a container can't set it (host-wide, read-only
# inside), so it's done on the Docker Linux VM — see run-lab.sh --aslr.

FROM debian:12.6-slim
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential gcc-multilib gdb curl ca-certificates \
        netcat-openbsd \
        python3 python3-pip python3-venv \
        openssl imagemagick libimage-exiftool-perl testdisk sleuthkit nmap \
        binutils file less vim-tiny unzip \
    && rm -rf /var/lib/apt/lists/*

# Disposable single-purpose image, so --break-system-packages is fine here.
RUN pip3 install --no-cache-dir --break-system-packages bcrypt pyopenssl pem

# Activity 2 dictionary, baked in so it doesn't depend on network at runtime.
RUN mkdir -p /opt/lab/wordlists && \
    curl -fsSL -o /opt/lab/wordlists/10k-most-common.txt \
      https://raw.githubusercontent.com/danielmiessler/SecLists/master/Passwords/Common-Credentials/10k-most-common.txt \
    || echo "WARNING: dictionary download failed; fetch it manually into /opt/lab/wordlists/"

# Starter files (simple_web_server.py, victim-2020, sample media) are NOT baked
# in — fetch from the companion site, or mount them (run-lab.sh mounts ./starter-files).
WORKDIR /opt/lab
CMD ["/bin/bash"]
