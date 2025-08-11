# Compiler Theory Starter (Gitpod + CMake + Flex/Bison)

A minimal project you can run entirely in your browser via **Gitpod**. It sets up:
- GCC/Clang toolchains
- Flex & Bison
- CMake build system
- A tiny expression grammar with a scanner and parser

## Quick Start (Gitpod)

1. Push this repo to GitHub (or fork your own copy).
2. Open: `https://gitpod.io/#<YOUR-REPO-URL>`
3. Gitpod will build the Docker image (first run only), then configure and build.
4. Run:
   ```bash
   ./build/minic
   ```
   Type an expression like `1 + 2 * (3 - 4)` and press Enter. CTRL+D (or CTRL+Z on Windows shell) to end input.

## Local Build (optional)

```bash
cmake -S . -B build
cmake --build build
./build/minic
```

## Project Layout

```
.
├── .gitpod.yml
├── .gitpod.Dockerfile
├── CMakeLists.txt
├── include/
│   └── ast.hpp
├── src/
│   ├── lexer.l
│   ├── parser.y
│   └── main.cpp
└── README.md
```
