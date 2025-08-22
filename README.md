# Hopes Text Editor

A lightweight, terminal-based text editor with syntax highlighting for C/C++.

## Features

- **Syntax highlighting** for C/C++ files
- **Search functionality** with real-time highlighting
- **Simple WASD navigation** for easy cursor movement
- **Cross-platform support** (Linux, macOS, Windows)
- **Minimal dependencies** - only requires a C compiler
- **File type detection** with automatic syntax highlighting
- **Multi-line comment support** with proper highlighting
- **Non-printable character display** with inverted colors

## Installation

### Linux/macOS
```bash
git clone https://github.com/MobsLInep/hopes-editor.git
cd hopes-editor
chmod +x install.sh
./install.sh
```

### Windows
```batch
git clone https://github.com/MobsLInep/hopes-editor.git
cd hopes-editor
install.bat
```

### Manual Installation
```bash
# Clone the repository
git clone https://github.com/MobsLInep/hopes-editor.git
cd hopes-editor

# Build the editor
make

# Install (Linux/macOS)
sudo make install

# Or build for Windows
make windows
```

## Usage

```bash
# Open existing file
hopes filename.txt

# Create new file  
hopes newfile.cpp

# View help
hopes --help

# Check version
hopes --version
```

## Controls

- **WASD**: Move cursor (W=up, S=down, A=left, D=right)
- **H**: Move to beginning of line
- **L**: Move to end of line  
- **Ctrl+S**: Save file
- **Ctrl+F**: Find text
- **Ctrl+Q**: Quit
- **Enter**: Insert new line
- **Backspace**: Delete character

## Supported File Types

Currently supports syntax highlighting for:
- **C/C++** (.c, .cpp, .h files)
- **Keywords**: if, while, for, switch, return, etc.
- **Types**: int, long, double, float, char, etc.
- **Comments**: Single-line (//) and multi-line (/* */)
- **Strings**: Both single and double quotes
- **Numbers**: Integer and decimal numbers

## Project Structure

```
hopes-editor/
├── src/
│   └── hopes.c          # Main source code
├── Makefile             # Build configuration
├── install.sh           # Linux/macOS installation script
├── install.bat          # Windows installation script
├── uninstall.sh         # Linux/macOS uninstall script
├── uninstall.bat        # Windows uninstall script
└── README.md            # This file
```

## Building from Source

### Prerequisites
- GCC or compatible C compiler
- Make (for Linux/macOS)

### Build Commands
```bash
# Build for current platform
make

# Build for Windows
make windows

# Clean build files
make clean
```

## Uninstall

### Linux/macOS
```bash
./uninstall.sh
```

### Windows
```batch
uninstall.bat
```

### Manual Uninstall
```bash
# Linux/macOS
sudo make uninstall

# Windows: Delete the installation directory manually
```

## Development

### Adding New File Types
To add support for new file types, modify the `HLDB` array in `src/hopes.c`:

```c
struct editorSyntax HLDB[] = {
    {
        "c",
        C_HL_extensions,
        C_HL_keywords,
        "//", "/*", "*/",
        HL_HIGHLIGHT_NUMBERS | HL_HIGHLIGHT_STRINGS
    },
    // Add new file types here
};
```

### Compiling for Development
```bash
# Debug build
gcc -Wall -Wextra -g -o hopes src/hopes.c

# Release build
gcc -Wall -Wextra -O2 -o hopes src/hopes.c
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is open source. See the LICENSE file for details.

## Acknowledgments

- Based on the Kilo text editor tutorial
- Adapted for Windows compatibility
- Enhanced with additional features and improved distribution

## Support

If you encounter any issues:
1. Check the help: `hopes --help`
2. Ensure you have a C compiler installed
3. Try building from source
4. Open an issue on GitHub

---

**Hopes Text Editor** - A simple, fast, and powerful terminal editor.
