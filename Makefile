# Makefile for Hopes Text Editor
CC = gcc
CFLAGS = -Wall -Wextra -pedantic -std=c99
TARGET = hopes
SRCDIR = src
SOURCES = $(SRCDIR)/hopes.c
PREFIX = /usr/local
BINDIR = $(PREFIX)/bin

# Default target
all: $(TARGET)

# Build the editor
$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCES)

# Install the editor (Linux/macOS)
install: $(TARGET)
	@echo "Installing Hopes Text Editor..."
	sudo cp $(TARGET) $(BINDIR)/
	sudo chmod +x $(BINDIR)/$(TARGET)
	@echo "Installation complete! You can now use 'hopes filename.txt'"

# Uninstall the editor (Linux/macOS)
uninstall:
	@echo "Uninstalling Hopes Text Editor..."
	sudo rm -f $(BINDIR)/$(TARGET)
	@echo "Uninstall complete!"

# Clean build files
clean:
	rm -f $(TARGET)

# Windows build
windows: $(SOURCES)
	gcc $(CFLAGS) -o $(TARGET).exe $(SOURCES)

.PHONY: all install uninstall clean windows
