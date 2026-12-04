# Debian 8 (jessie), the environment the project was built with (gcc 4.9).
# debian/eol images point apt at archive.debian.org.
FROM debian/eol:jessie

RUN apt-get update && apt-get install -y \
      gcc \
      make \
      nasm \
      qemu-utils \
    && rm -rf /var/lib/apt/lists/*

CMD cd /sources/Toolchain && make all && cd .. && make clean && make all
