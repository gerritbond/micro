#!/bin/bash

set -e

# Check if app name is provided
if [ -z "$1" ]; then
  echo "Error: App name is required"
  echo "Usage: npm run create-app <app-name>"
  exit 1
fi

APP_NAME=$1
APP_DIR="apps/$APP_NAME"

# Check if app already exists
if [ -d "$APP_DIR" ]; then
  echo "Error: App '$APP_NAME' already exists in apps/ directory"
  exit 1
fi

# Validate app name (alphanumeric and hyphens only)
if ! [[ "$APP_NAME" =~ ^[a-z0-9-]+$ ]]; then
  echo "Error: App name must contain only lowercase letters, numbers, and hyphens"
  exit 1
fi

echo "Creating new microfrontend: $APP_NAME"

# Copy sample app structure
cp -r apps/sample "$APP_DIR"

# Find next available port
NEXT_PORT=3001
while [ -d "apps" ]; do
  if grep -q "port: $NEXT_PORT" apps/*/vite.config.ts 2>/dev/null; then
    NEXT_PORT=$((NEXT_PORT + 1))
  else
    break
  fi
done

echo "Assigning port: $NEXT_PORT"

# Update package.json with new app name
sed -i.bak "s/@micro\/sample/@micro\/$APP_NAME/g" "$APP_DIR/package.json"
rm "$APP_DIR/package.json.bak" 2>/dev/null || true

# Update vite.config.ts with new port
sed -i.bak "s/port: [0-9]\+/port: $NEXT_PORT/g" "$APP_DIR/vite.config.ts"
rm "$APP_DIR/vite.config.ts.bak" 2>/dev/null || true

# Update index.html title
TITLE_CASE=$(echo "$APP_NAME" | sed 's/-/ /g' | sed 's/\b\(.\)/\u\1/g')
sed -i.bak "s/Microfrontend Sample/Microfrontend $TITLE_CASE/g" "$APP_DIR/index.html"
rm "$APP_DIR/index.html.bak" 2>/dev/null || true

# Update app.tsx title
sed -i.bak "s/Microfrontend Sample/Microfrontend $TITLE_CASE/g" "$APP_DIR/src/app.tsx"
rm "$APP_DIR/src/app.tsx.bak" 2>/dev/null || true

# Create symlink in top-level dist directory
echo "Creating symlink in dist directory..."
mkdir -p dist
ln -sf "../apps/$APP_NAME/dist" "dist/$APP_NAME"

echo ""
echo "✓ Created new microfrontend: $APP_NAME"
echo "  Location: $APP_DIR"
echo "  Package: @micro/$APP_NAME"
echo "  Port: $NEXT_PORT"
echo "  Symlink: dist/$APP_NAME -> $APP_DIR/dist"
echo ""
echo "Next steps:"
echo "  1. npm install (from root directory)"
echo "  2. npm run dev -w @micro/$APP_NAME"
echo "  3. npm run build -w @micro/$APP_NAME"
echo "  4. npm run clean -w @micro/$APP_NAME"
echo ""
