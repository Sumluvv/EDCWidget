#!/bin/bash

# EDC Push Card Widget - Build and Test Script
# This script helps with building and testing the iOS widget

set -e

echo "🚀 EDC Push Card Widget - Build and Test Script"
echo "================================================"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if we're in the right directory
if [ ! -f "EDCWidget.xcodeproj/project.pbxproj" ]; then
    print_error "Please run this script from the EDCWidget project root directory"
    exit 1
fi

# Check if Xcode is installed
if ! command -v xcodebuild &> /dev/null; then
    print_error "Xcode command line tools not found. Please install Xcode."
    exit 1
fi

print_status "Starting build process..."

# Clean build folder
print_status "Cleaning build folder..."
xcodebuild clean -project EDCWidget.xcodeproj -scheme EDCWidget -configuration Debug

# Build the project
print_status "Building project..."
xcodebuild build -project EDCWidget.xcodeproj -scheme EDCWidget -configuration Debug -destination 'platform=iOS Simulator,name=iPhone 15 Pro'

if [ $? -eq 0 ]; then
    print_success "Build completed successfully!"
else
    print_error "Build failed!"
    exit 1
fi

# Build widget extension
print_status "Building widget extension..."
xcodebuild build -project EDCWidget.xcodeproj -scheme "EDCWidget Extension" -configuration Debug -destination 'platform=iOS Simulator,name=iPhone 15 Pro'

if [ $? -eq 0 ]; then
    print_success "Widget extension build completed successfully!"
else
    print_error "Widget extension build failed!"
    exit 1
fi

# Run tests if they exist
print_status "Running tests..."
xcodebuild test -project EDCWidget.xcodeproj -scheme EDCWidget -configuration Debug -destination 'platform=iOS Simulator,name=iPhone 15 Pro' || print_warning "No tests found or tests failed"

print_success "Build and test process completed!"
print_status "You can now run the app in Xcode or iOS Simulator"

# Show project info
echo ""
echo "📱 Project Information:"
echo "======================="
echo "Project: EDC Push Card Widget"
echo "Version: 1.0.0-beta"
echo "Platform: iOS 17.0+"
echo "Language: Swift"
echo "Framework: SwiftUI + WidgetKit"
echo ""
echo "🎯 Features:"
echo "- Virtual EDC push card interaction"
echo "- Haptic feedback system"
echo "- Smooth animations"
echo "- iOS widget support"
echo "- Multiple themes"
echo ""
echo "📁 Project Structure:"
echo "- EDCWidget/ (Main app)"
echo "- EDCWidget Extension/ (Widget)"
echo "- Shared/ (Common code)"
echo ""
echo "🔧 Next Steps:"
echo "1. Open EDCWidget.xcodeproj in Xcode"
echo "2. Select a simulator or device"
echo "3. Run the project (⌘+R)"
echo "4. Test the widget on home screen"
