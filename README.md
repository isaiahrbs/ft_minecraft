# ft_minecraft

The start of a voxel game engine in C++ and OpenGL, inspired by Minecraft. Work in progress.

![Personal project](https://img.shields.io/badge/personal-project-lightgrey?style=flat) ![C++98](https://img.shields.io/badge/C%2B%2B-98-blue?style=flat) ![OpenGL 3.3](https://img.shields.io/badge/OpenGL-3.3%20core-5586A4?style=flat)

## Overview

Personal project to learn modern OpenGL by building a block-based world step by step. It is at an early stage: the current code sets up the window, the OpenGL context and the main loop. Rendering is not implemented yet.

## Current state

- Creates a 1270x720 window with GLFW
- Requests an OpenGL 3.3 core profile context
- Loads OpenGL function pointers with GLAD
- Runs an event loop (`glfwPollEvents` / `glfwSwapBuffers`) until the window is closed, then cleans up

## How it works

- `src/create_window.cpp` exposes `create_window(width, height)`. It initialises GLFW, sets the context hints, creates the window, makes the context current and calls `gladLoadGLLoader`. On any failure it releases what was created and returns `NULL`.
- `minecraft.cpp` calls `create_window()` and runs the main loop.
- `glad/` contains the generated GLAD loader, compiled together with the project.

## Build & run

Requirements (Linux): a C++ compiler, `make`, GLFW 3 and OpenGL development packages, X11 libraries.

```bash
# Debian / Ubuntu
sudo apt install build-essential libglfw3-dev libgl1-mesa-dev libx11-dev libxrandr-dev libxi-dev

make
./minecraft
```

## Project structure

```
.
├── minecraft.cpp          # entry point and main loop
├── src/create_window.cpp  # GLFW + GLAD setup
├── inc/setup_window.hpp
├── glad/                  # OpenGL loader (generated)
└── Makefile
```

## Next steps

- Shaders and a first textured cube
- Camera with mouse and keyboard controls
- Chunk storage and mesh generation for visible block faces
- Procedural terrain
