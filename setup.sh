#!/bin/bash

echo "Checking for HarmonyOS SDK..."
if [ -z "$HUAWEI_HOME" ]; then
  echo "WARNING: HUAWEI_HOME is not set. Please set it to your HarmonyOS SDK location."
else
  echo "HUAWEI_HOME found: $HUAWEI_HOME"
fi

echo "Checking for Node.js..."
if command -v node >/dev/null 2>&1; then
  echo "Node.js found: $(node -v)"
else
  echo "ERROR: Node.js is required but not found."
fi

echo "Checking for ohpm..."
if command -v ohpm >/dev/null 2>&1; then
  echo "ohpm found: $(ohpm -v)"
else
  echo "WARNING: ohpm (OpenHarmony Package Manager) not found in PATH."
fi

echo "Setup check complete. Open this project in DevEco Studio to build and run."
