FROM gitpod/workspace-full:latest

# Preinstall compiler toolchain, Flex, Bison, LLVM/Clang and CMake helpers
USER root
RUN apt-get update &&     apt-get install -y --no-install-recommends         build-essential         cmake         flex         bison         clang         lldb         llvm     && rm -rf /var/lib/apt/lists/*
USER gitpod
