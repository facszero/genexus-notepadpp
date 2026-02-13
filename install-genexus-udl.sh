#!/bin/bash

# =============================================================================
# GeneXus Language Package Installer for Notepad++
# Author: Fernando Cañete
# Version: 1.0.0
# Date: 2026-02-12
# =============================================================================

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored messages
print_success() {
    echo -e "${GREEN}[OK]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

# Banner
echo ""
echo "========================================================================"
echo "  GeneXus Language Package for Notepad++ - Installer"
echo "========================================================================"
echo ""
echo "This installer will copy the GeneXus.xml file to your Notepad++"
echo "user-defined languages folder."
echo ""

# Detect OS
OS_TYPE="unknown"
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS_TYPE="linux"
    print_info "Detected OS: Linux"
elif [[ "$OSTYPE" == "darwin"* ]]; then
    OS_TYPE="mac"
    print_info "Detected OS: macOS"
else
    print_warning "Unknown OS: $OSTYPE"
fi
echo ""

# Define paths based on OS
if [ "$OS_TYPE" == "linux" ]; then
    # Linux with Wine
    WINE_PREFIX="${WINE_PREFIX:-$HOME/.wine}"
    APPDATA_PATH="$WINE_PREFIX/drive_c/users/$USER/Application Data/Notepad++"
    
    # Alternative paths
    if [ ! -d "$APPDATA_PATH" ]; then
        APPDATA_PATH="$HOME/.wine/drive_c/users/$USER/AppData/Roaming/Notepad++"
    fi
elif [ "$OS_TYPE" == "mac" ]; then
    # macOS with Wine
    WINE_PREFIX="${WINE_PREFIX:-$HOME/.wine}"
    APPDATA_PATH="$WINE_PREFIX/drive_c/users/$USER/Application Data/Notepad++"
    
    # Alternative paths
    if [ ! -d "$APPDATA_PATH" ]; then
        APPDATA_PATH="$HOME/.wine/drive_c/users/$USER/AppData/Roaming/Notepad++"
    fi
else
    print_error "Unsupported operating system"
    exit 1
fi

UDL_FOLDER="$APPDATA_PATH/userDefineLangs"
SOURCE_FILE="GeneXus.xml"
DEST_FILE="$UDL_FOLDER/GeneXus.xml"

# Check if source file exists
if [ ! -f "$SOURCE_FILE" ]; then
    print_error "Source file '$SOURCE_FILE' not found!"
    echo ""
    echo "Please make sure you run this installer from the same folder"
    echo "where GeneXus.xml is located."
    echo ""
    exit 1
fi

print_success "Found source file: $SOURCE_FILE"
echo ""

# Check if Notepad++ config folder exists
if [ ! -d "$APPDATA_PATH" ]; then
    print_error "Notepad++ configuration folder not found!"
    echo ""
    echo "Expected location: $APPDATA_PATH"
    echo ""
    echo "Please make sure:"
    echo "1. Notepad++ is installed (possibly via Wine)"
    echo "2. Notepad++ has been run at least once"
    echo "3. WINE_PREFIX is set correctly if using a custom Wine prefix"
    echo ""
    echo "You can set WINE_PREFIX like this:"
    echo "  export WINE_PREFIX=/path/to/your/wine/prefix"
    echo "  ./install-genexus-udl.sh"
    echo ""
    exit 1
fi

print_success "Found Notepad++ configuration folder"
echo "       Location: $APPDATA_PATH"
echo ""

# Create userDefineLangs folder if it doesn't exist
if [ ! -d "$UDL_FOLDER" ]; then
    print_info "Creating userDefineLangs folder..."
    mkdir -p "$UDL_FOLDER"
    if [ $? -ne 0 ]; then
        print_error "Could not create folder!"
        exit 1
    fi
    print_success "Folder created successfully"
else
    print_success "Found userDefineLangs folder"
fi
echo "       Location: $UDL_FOLDER"
echo ""

# Check if destination file already exists
if [ -f "$DEST_FILE" ]; then
    print_warning "GeneXus.xml already exists in the destination folder!"
    echo ""
    read -p "Do you want to overwrite it? (y/N): " OVERWRITE
    
    if [[ ! "$OVERWRITE" =~ ^[Yy]$ ]]; then
        echo ""
        print_info "Installation cancelled by user."
        echo ""
        exit 0
    fi
    echo ""
    print_info "Overwriting existing file..."
fi

# Copy the file
print_info "Installing GeneXus language definition..."
cp "$SOURCE_FILE" "$DEST_FILE"
if [ $? -ne 0 ]; then
    print_error "Could not copy file!"
    echo ""
    echo "Please check that:"
    echo "1. You have write permissions to the folder"
    echo "2. Notepad++ is closed"
    echo "3. The file is not locked by another program"
    echo ""
    exit 1
fi

# Set proper permissions
chmod 644 "$DEST_FILE"

echo ""
echo "========================================================================"
echo "  Installation Successful!"
echo "========================================================================"
echo ""
echo "The GeneXus language package has been installed successfully."
echo ""
echo "Next steps:"
echo "1. Close Notepad++ if it's currently running"
echo "2. Start Notepad++"
echo "3. Open a .gx or .prg file"
echo "4. Go to Language menu - you should see 'GeneXus' in the list"
echo ""
echo "The syntax highlighting will be applied automatically to .gx and .prg files."
echo ""
echo "Installation details:"
echo "    Source: $SOURCE_FILE"
echo "    Destination: $DEST_FILE"
echo ""
echo "========================================================================"
echo ""

# Ask if user wants to view the installation folder
read -p "Would you like to open the installation folder? (y/N): " OPENFOLDER

if [[ "$OPENFOLDER" =~ ^[Yy]$ ]]; then
    if command -v xdg-open &> /dev/null; then
        xdg-open "$UDL_FOLDER"
    elif command -v open &> /dev/null; then
        open "$UDL_FOLDER"
    elif command -v nautilus &> /dev/null; then
        nautilus "$UDL_FOLDER"
    else
        echo "Could not open folder automatically."
        echo "Please navigate to: $UDL_FOLDER"
    fi
fi

echo ""
print_success "Thank you for using GeneXus Language Package for Notepad++!"
echo ""
echo "Report issues at: https://github.com/fcañete/genexus-notepadpp/issues"
echo ""
