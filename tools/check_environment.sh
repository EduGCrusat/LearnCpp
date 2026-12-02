#!/usr/bin/env bash

set -euo pipefail

export LC_ALL=C

CXX="/usr/bin/g++"
STD="c++20"

# Operating system
echo "=== Operating System ==="
grep '^PRETTY_NAME=' /etc/os-release
uname -m

# Compilers
echo
echo "=== Compilers ==="
gcc --version | head -n 1
"$CXX" --version | head -n 1

# Assembler and linker used by G++
echo
echo "=== Binutils ==="
"$("$CXX" -print-prog-name=as)" --version | head -n 1
"$("$CXX" -print-prog-name=ld)" --version | head -n 1

# Standard C++ library
echo
echo "=== Standard Library ==="
dpkg-query -W libstdc++6

printf '#include <version>\n' |
    "$CXX" -std="$STD" -dM -E -x c++ - |
    grep -E '^#define (__GLIBCXX__|_GLIBCXX_RELEASE) '

# Debugger
echo
echo "=== Debugger ==="
gdb --version | head -n 1

# C++ language standard
echo
echo "=== C++ Standard ==="
"$CXX" -std="$STD" -dM -E -x c++ /dev/null |
    grep '^#define __cplusplus '

# Git
echo
echo "=== Version Control ==="
git --version

# Visual Studio Code
echo
echo "=== Editor ==="
if command -v code >/dev/null 2>&1; then
    code --version | head -n 1

    echo
    echo "=== C/C++ Extension ==="
    code --list-extensions --show-versions |
        grep -i '^ms-vscode.cpptools@' ||
        echo "C/C++ extension not found"
else
    echo "VS Code not found in PATH"
fi
