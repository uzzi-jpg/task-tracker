#!/bin/bash

echo "================================"
echo "Task Tracker - Build Script"
echo "================================"
echo ""

# Check for Node.js
if ! command -v node &> /dev/null
then
    echo "ERROR: Node.js is not installed!"
    echo "Please download from: https://nodejs.org/"
    exit 1
fi

echo "Node.js found!"
echo ""

echo "Installing dependencies..."
npm install

echo ""
echo "================================"
echo "Choose what to do:"
echo "================================"
echo "1. Run app (test)"
echo "2. Build for your OS"
echo "3. Build all platforms"
echo ""

read -p "Enter choice (1-3): " choice

case $choice in
    1)
        echo ""
        echo "Starting app..."
        npm start
        ;;
    2)
        echo ""
        if [[ "$OSTYPE" == "darwin"* ]]; then
            echo "Building for Mac..."
            npm run build-mac
        else
            echo "Building for Linux..."
            npm run build-linux
        fi
        echo ""
        echo "Done! Check the 'dist' folder"
        ;;
    3)
        echo ""
        echo "Building all platforms..."
        npm run build-win
        npm run build-mac
        npm run build-linux
        echo ""
        echo "Done! Check the 'dist' folder"
        ;;
    *)
        echo "Invalid choice!"
        ;;
esac

