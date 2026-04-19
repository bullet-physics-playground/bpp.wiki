# Bullet Physics Playground (bpp)

A cross-platform physics simulation software for prototyping and experimenting with [Bullet Physics](http://bulletphysics.org). It combines a real-time OpenGL-based GUI for visualization with a command-line interface for batch processing and scripting.

## Features

- **Physics Simulation:** Powered by Bullet Physics, supporting rigid body dynamics, collisions, and constraints.
- **GUI:** Interactive 3D visualization with fly/revolve camera modes, keyboard controls (S: start/stop, P: POV-Ray mode, G: screenshot, A: axis, F: FPS, Space: camera toggle), and QGLViewer help (H).
- **Scripting:** Extend simulations using Lua for automation and custom behaviors.
- **Import/Export:**
  - Import models from OpenSCAD
  - Export scenes to POV-Ray for photorealistic rendering
- **CLI:** Run simulations non-interactively, pipe data to gnuplot for plotting results (e.g., `bpp -n 200 -f demo.lua | gnuplot -e "..."`).

## Build & Usage

Requires Qt5/Qt6, Bullet Physics, and Lua. Build with `qmake && make`. Run GUI with `./bpp` or use CLI flags (`-n` for frames, `-f` for script).

## Documentation

See the [wiki](https://github.com/bullet-physics-playground/bpp/wiki) for detailed guides on building, usage, and Lua bindings.

## Table of Contents

- [Home](./Home.md)
- [Basic Usage HOWTO](./Basic-Usage-HOWTO.md)
- [LUA Bindings Reference](./LUA-Bindings-Reference.md)
- [Video post processing tools](./Video-post-processing-tools.md)
- [POV-Ray on Amazon EC2](./POV–Ray-on-Amazon-EC2.md)
- [Build a Debian/Ubuntu package](./Build-a-Debian---Ubuntu-package.md)
- [Build on Linux](./Build-on-Linux.md)
- [Build on Mac OS X](./Build-on-Mac-OS-X.md)
- [Build on Windows](./Build-on-Windows.md)
- [Build on Windows with MSYS2](./Build-on-Windows-with-MSYS2.md)
- [Build on Debian Bullseye](./Build-on-Debian---Bullseye.md)
- [Build on Debian Bookworm](./Build-on-Debian---Bookworm.md)
- [Build on Debian Trixie](./Build-on-Debian---Trixie.md)
- [Build on Ubuntu 24.04](./Build-on-Ubuntu-24.04.md)
- [Build on Ubuntu 25.10](./Build-on-Ubuntu-25.10.md)
- [Build on Ubuntu 26.04](./Build-on-Ubuntu-26.04.md)