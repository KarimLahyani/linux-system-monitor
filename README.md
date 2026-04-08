# Linux Real-Time System Monitor

## Overview
This project is a **real-time system monitoring and scheduling simulator** for Linux.  
It implements a **preemptive priority scheduler** with live system analysis, starvation detection, and reporting.

The system provides:
- Real-time performance monitoring
- Scheduling simulation
- Log generation
- HTML report visualization
- GTK3 graphical interface

---

## Features

- Preemptive priority scheduling simulation
- Real-time system metrics monitoring
- Starvation detection
- Log generation and analysis
- HTML report generation
- GTK3-based graphical user interface

---

## Tech Stack

- **C (C11)** — core system logic
- **POSIX / Linux APIs** — system interaction
- **Bash** — scripting & execution
- **GTK3** — GUI visualization
- **Makefile** — build automation

sudo apt install libgtk-3-dev
make all

---

## Project Structure
├── src/
│ ├── analyze.c
│ ├── report_generator.c
│ ├── gtk_gui.c
├── build/ # generated binaries (auto-created)
├── logs/ # runtime logs (auto-created)
├── config/
├── Makefile
└── README.md

### Install required tools:

```bash
sudo apt update
sudo apt install build-essential