#!/bin/bash
# pro-level OpenGL build script

BUILD_DIR="build"
NUM_THREADS=$(nproc)

mkdir -p $BUILD_DIR
cd $BUILD_DIR || exit

# configure + export compile_commands.json
cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=ON ..

echo "Generating CMake files..."
cmake ..

echo "Building project with $NUM_THREADS threads..."
make -j$NUM_THREADS

# symlink compile_commands.json to root (for clangd)
ln -sf compile_commands.json ..

echo "Build finished! Binary is in $BUILD_DIR/"
