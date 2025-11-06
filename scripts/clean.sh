#!/bin/bash

set -e

# Check if a specific app name is provided
if [ -n "$1" ]; then
  APP_NAME=$1
  APP_DIR="apps/$APP_NAME"

  if [ ! -d "$APP_DIR" ]; then
    echo "Error: App '$APP_NAME' not found in apps/ directory"
    exit 1
  fi

  echo "Cleaning $APP_NAME..."

  # Remove dist folder
  if [ -d "$APP_DIR/dist" ]; then
    rm -rf "$APP_DIR/dist"
    echo "  ✓ Removed $APP_DIR/dist"
  else
    echo "  ⊘ No dist folder found"
  fi

  # Remove node_modules
  if [ -d "$APP_DIR/node_modules" ]; then
    rm -rf "$APP_DIR/node_modules"
    echo "  ✓ Removed $APP_DIR/node_modules"
  else
    echo "  ⊘ No node_modules found"
  fi

  echo ""
  echo "✓ Cleaned $APP_NAME"

else
  # Clean all workspaces
  echo "Cleaning all workspaces..."

  # Clean root node_modules
  if [ -d "node_modules" ]; then
    echo "  ✓ Removing root node_modules"
    rm -rf node_modules
  fi

  # Clean apps
  for app_dir in apps/*; do
    if [ -d "$app_dir" ] && [ -d "$app_dir/node_modules" -o -d "$app_dir/dist" ]; then
      app_name=$(basename "$app_dir")
      echo "  ✓ Cleaning $app_name"
      rm -rf "$app_dir/node_modules" "$app_dir/dist"
    fi
  done

  # Clean packages
  for pkg_dir in packages/*; do
    if [ -d "$pkg_dir" ] && [ -d "$pkg_dir/node_modules" -o -d "$pkg_dir/dist" ]; then
      pkg_name=$(basename "$pkg_dir")
      echo "  ✓ Cleaning $pkg_name"
      rm -rf "$pkg_dir/node_modules" "$pkg_dir/dist"
    fi
  done

  echo ""
  echo "✓ All workspaces cleaned"
fi
