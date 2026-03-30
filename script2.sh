#!/bin/bash

# FOSS Package Inspector

PACKAGE="$1"

# Check if package name is provided
if [[ -z "$PACKAGE" ]]; then
    echo "Usage: $0 <package-name>"
    exit 1
fi

# Function: Print package info
print_info() {
    echo "🔍 Inspecting package: $PACKAGE"
    echo "----------------------------------"
    rpm -qi "$PACKAGE" | grep -E 'Name|Version|License|Summary'
    echo "----------------------------------"
}

# Function: Philosophy note
philosophy_note() {
    case "${PACKAGE,,}" in
        httpd)
            echo "💡 Apache: the web server that built the open internet"
            ;;
        mysql)
            echo "💡 MySQL: open source at the heart of millions of apps"
            ;;
        vlc)
            echo "💡 VLC: plays anything, anywhere — freedom in media"
            ;;
        firefox)
            echo "💡 Firefox: privacy-first browsing for the open web"
            ;;
        git)
            echo "💡 Git: distributed version control empowering developers"
            ;;
        *)
            echo "💡 FOSS philosophy: software freedom to use, study, modify, and share"
            ;;
    esac
}

# Check if package is installed
if rpm -q "$PACKAGE" &>/dev/null; then
    echo "✅ $PACKAGE is installed."
    print_info
else
    echo "❌ $PACKAGE is NOT installed."
fi

# Always show philosophy note
philosophy_note
