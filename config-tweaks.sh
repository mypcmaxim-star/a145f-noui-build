#!/bin/bash
cd "`$(dirname `"`$0`")/kernel"
./scripts/config -d LTO_CLANG_THIN -d LTO_CLANG_FULL -e LTO_NONE -d WERROR
make ARCH=arm64 LLVM=1 olddefconfig
