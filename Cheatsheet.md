# VS Code — C++ Cheat Sheet

## Build and Run

| Shortcut | Action |
|----------|--------|
| Ctrl + Shift + B | Build active C++ file |
| Ctrl + F5 | Build and run without debugging |
| F5 | Build and start debugging (stop at main) |

## Debugging

| Shortcut | Action |
|----------|--------|
| F9 | Toggle breakpoint |
| F5 | Continue execution |
| F10 | Step Over |
| F11 | Step Into |
| Shift + F11 | Step Out |
| Shift + F5 | Stop debugging |
| Ctrl + Shift + F5 | Restart debugging |

## General IDE Shortcuts

| Shortcut | Action |
|----------|--------|
| Ctrl + S | Save file |
| Ctrl + P | Quick file search |
| Ctrl + Shift + P | Command Palette |
| Ctrl + Shift + E | File Explorer |
| Ctrl + Shift + D | Run and Debug panel |
| Ctrl + Shift + G | Source Control panel |
| Ctrl + ` | Toggle integrated terminal |
| Ctrl + / | Toggle line comment |
| Shift + Alt + F | Format document |
| F12 | Go to definition |
| Shift + F12 | Find all references |
| F2 | Rename symbol |

## Environment

- OS: Ubuntu 22.04 LTS
- Compiler: G++ 11.4.0
- Debugger: GDB 12.1
- Language standard: C++20

## Workspace Configuration

- `.vscode/tasks.json`: Build configuration.
- `.vscode/launch.json`: Debug configuration.
- `.vscode/settings.json`: Editor and IntelliSense settings.

## Important Notes

- Always open the root workspace in VS Code.
- Select the desired `.cpp` file before building or debugging.
- The current build configuration compiles only the active file.
- Executables are generated in the corresponding source directory.
- Debugging automatically stops at the beginning of `main()`.
