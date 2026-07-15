# Linux Multi-Language Programming Setup

This guide explains how to set up Ubuntu (or other Debian-based Linux distributions) to compile and run Project Euler solutions written in:

- C
- C++
- Java
- C#
- Python

using a single `Makefile`.

---

## Project Structure

```text
Problem_0/
│
├── PROBLEM_0.md
├── Makefile
├── Problem_0.c
├── Problem_0.cpp
├── Problem_0.java
├── Problem_0.cs
└── Problem_0.py
```

---

## Update the System

```bash
sudo apt update
sudo apt upgrade
```

---

## Install C Compiler (GCC)

```bash
sudo apt install build-essential
```

Verify the installation:

```bash
gcc --version
```

---

## Install C++ Compiler (G++)

```bash
sudo apt install g++
```

Verify the installation:

```bash
g++ --version
```

---

## Install Java

Install OpenJDK.

```bash
sudo apt install default-jdk
```

Verify the installation:

```bash
java --version
javac --version
```

---

## Install C# (Mono)

Install the Mono runtime and compiler.

```bash
sudo apt install mono-complete
```

Verify the installation:

```bash
mono --version
mcs --version
```

---

## Install Python

Python is installed by default on most Linux distributions.

Verify the installation:

```bash
python3 --version
```

Install Python if necessary.

```bash
sudo apt install python3
```

---

## Install Make

```bash
sudo apt install make
```

Verify the installation:

```bash
make --version
```

---

## Automated Setup

For a quicker, cross-distro setup (Debian/Ubuntu, Fedora/RHEL, or Arch), you can use the `install_runtimes.sh` script instead of running the commands above manually:

```bash
chmod +x install_runtimes.sh
./install_runtimes.sh
```

---

## Running the Solutions

Navigate to the problem directory.

```bash
cd Problem_0
```

Run every language implementation.

```bash
make
```

---

## Run Individual Languages

### C

```bash
make c
```

### C++

```bash
make cpp
```

### Java

```bash
make java
```

### C#

```bash
make cs
```

### Python

```bash
make python
```

---

## Clean Generated Files

Remove all generated executables and compiled files.

```bash
make clean
```

---

## Supported Operating Systems

- Ubuntu
- Debian
- Linux Mint
- Pop!_OS
- WSL Ubuntu
- Other Debian-based Linux distributions