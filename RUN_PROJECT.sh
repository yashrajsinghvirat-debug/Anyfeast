#!/bin/bash

echo "🍽️  AnyFeast Onboarding Prototype Setup"
echo "=========================================="

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed or not in PATH"
    echo "Please install Flutter from https://flutter.dev/docs/get-started/install"
    echo "Then run 'flutter doctor' to verify installation"
    exit 1
fi

echo "✅ Flutter found"

# Get dependencies
echo "📦 Installing dependencies..."
flutter pub get

if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully"
else
    echo "❌ Failed to install dependencies"
    exit 1
fi

# Enable web support
echo "🌐 Enabling web support..."
flutter config --enable-web

if [ $? -eq 0 ]; then
    echo "✅ Web support enabled"
else
    echo "❌ Failed to enable web support"
    exit 1
fi

# Run on Chrome
echo "🚀 Launching on Chrome..."
flutter run -d chrome
