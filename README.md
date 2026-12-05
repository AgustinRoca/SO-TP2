# os-os-exercise

Second assignment (TP2) for Operating Systems (Sistemas Operativos) at ITBA, second semester of 2019.

A 64-bit kernel for x86-64, built on the course's x64BareBones template (Pure64 bootloader and BMFS). It has two
interchangeable memory managers (buddy system and free list), a priority scheduler with foreground and background
processes, semaphores, mutexes, pipes and an interactive shell with built-in programs (`help`, `ps`, `mem`, `kill`,
`nice`, `block`, `loop`, `cat`, `wc`, `filter`, `sem` and a dining philosophers demo, `phylo [n]`, among others).
The group's report is in `Sistemas Operativos.pdf` (Spanish).

Authors: Agustín Roca ([@AgustinRoca](https://github.com/AgustinRoca)), Nicolás Britos
([@nicobritos](https://github.com/nicobritos)) and [@igrasso98](https://github.com/igrasso98).

## Build

The project was built with gcc 4.9 on Debian 8. The easiest way to reproduce that is Docker:

```bash
cd TPE
./docker.sh
```

This builds the image from `TPE/Dockerfile` and leaves the disk image in `TPE/Image/x64BareBonesImage.qcow2`.

To build without Docker you need an x86-64 Linux host with gcc, make, nasm and `qemu-img` (newer gcc versions may need
extra flags such as `-fno-stack-protector`; this has not been tested):

```bash
cd TPE
make -C Toolchain all
make all          # buddy memory manager (default)
make freeList     # free list memory manager instead
```

The memory manager is selected by rewriting `Kernel/include/modoMemManager.h`, so that file changes when you switch
managers; switching also recompiles the memory manager, so no `make clean` is needed.

## Run

Needs `qemu-system-x86_64`:

```bash
cd TPE
./run.sh
```

## Contents

- `TPE/Kernel/`: kernel (memory managers, scheduler, processes, semaphores, mutexes, pipes, drivers, syscalls).
- `TPE/Userland/SampleCodeModule/`: shell and user programs.
- `TPE/Bootloader/`: Pure64 and BMFS, from x64BareBones.
- `TPE/Toolchain/`: module packer used to build the image.
- `TPE/Image/`: builds the disk image.

## Known issues

- `|` runs the two commands one after the other. The kernel pipes (`ipc.c`) aren't connected to the shell and don't work.
- `cat` and `filter` work on their argument (`cat hello`, `filter hello`), not on standard input.
- The report says a process limit of 20; the code (`MAX_PROC`) allows 200.
- The buddy tree has room for 6826 nodes, so many small blocks run out of nodes before memory runs out (about 3400
  blocks of 128 bytes, 425 KiB of the 1 MiB).
- Memory a process allocates isn't freed when it exits, and syscall arguments aren't validated.
- `Userland/SampleCodeModule/snake.c` is a snake game that no shell command starts, and `Kernel/tests/` is a
  commented-out copy of the memory manager, not tests.

## Status

Finished coursework, not maintained. Some bugs were fixed in 2026 (the buddy allocator's node leak, `block`, killed
processes left in semaphore queues, `phylo` freeing memory twice, and shell parsing of `&`, `phylo n`, `cat` and
`filter`); see the commit history.

## License

The x64BareBones template is under the BSD license in `TPE/License.txt`; Pure64 and BMFS keep their own licenses
(`TPE/Bootloader/`). No license has been chosen for the rest of the code.
