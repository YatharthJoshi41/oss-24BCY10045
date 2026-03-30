#!/bin/bash

# Open Source Manifesto Generator

echo "Answer three questions to generate your manifesto."
echo ""

# Function to ensure non-empty input
ask_input() {
    local prompt="$1"
    local var
    while true; do
        read -rp "$prompt" var
        [[ -n "$var" ]] && break
        echo "⚠️  This field cannot be empty. Please try again."
    done
    echo "$var"
}

TOOL=$(ask_input "1. Name one open-source tool you use every day: ")
FREEDOM=$(ask_input "2. In one word, what does 'freedom' mean to you? ")
BUILD=$(ask_input "3. Name one thing you would build and share freely: ")

DATE=$(date '+%d %B %Y')
USER_NAME=$(whoami)
OUTPUT="manifesto_${USER_NAME}.txt"

# Generate manifesto
cat > "$OUTPUT" <<EOF
📝 Open Source Manifesto
------------------------
Author : $USER_NAME
Date   : $DATE

I believe in the power of open source, inspired daily by tools like $TOOL.
To me, freedom means $FREEDOM — a principle that drives innovation and collaboration.

I envision building and sharing $BUILD with the world, not for profit alone,
but to empower others, foster learning, and contribute to a global commons.

This is my commitment to openness, community, and the future of free software.
EOF

echo ""
echo "✅ Manifesto saved to $OUTPUT"
echo "----------------------------------"
cat "$OUTPUT"
