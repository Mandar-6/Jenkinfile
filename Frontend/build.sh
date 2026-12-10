#!/bin/bash
set -e  # stop immediately if any command fails
echo "Running build script..."
#Install dependencies
npm ci
#Build the project
npm run build
echo "Build complete!"
