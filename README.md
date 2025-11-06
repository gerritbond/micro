# Microfrontend Monorepo

A monorepo setup for microfrontend applications built with Preact and Vite.

## Structure

```
micro/
├── apps/                  # Microfrontend applications
│   ├── sample/           # Example microfrontend
│   └── test1/            # Another example microfrontend
├── dist/                 # Centralized build output (symlinks)
│   ├── sample/           # -> apps/sample/dist/
│   └── test1/            # -> apps/test1/dist/
├── packages/             # Shared packages and libraries
├── scripts/              # Utility scripts
│   └── create-app.sh     # Script to create new microfrontends
├── package.json          # Root package.json with workspace config
└── tsconfig.json         # Shared TypeScript configuration
```

## Technology Stack

- **Preact**: Lightweight React alternative for building UI components
- **Vite**: Fast build tool and dev server with HMR
- **TypeScript**: Type-safe development
- **npm workspaces**: Monorepo management

## Getting Started

### Prerequisites

- Node.js >= 18.0.0
- npm >= 9.0.0

### Installation

Install all dependencies across the monorepo:

```bash
npm install
```

### Development

Run all microfrontends in development mode:

```bash
npm run dev
```

Run a specific microfrontend using convenience scripts:

```bash
npm run dev:sample   # Start sample app on port 3001
npm run dev:test1    # Start test1 app on port 3002
```

Or use the workspace flag directly:

```bash
npm run dev -w @micro/sample
```

### Building

Build all microfrontends for production:

```bash
npm run build
```

Build a specific microfrontend using convenience scripts:

```bash
npm run build:sample   # Build sample app
npm run build:test1    # Build test1 app
```

Or use the workspace flag directly:

```bash
npm run build -w @micro/sample
```

Each microfrontend is built into a separate, independently deployable bundle in its `dist/` directory.

#### Build Output

Each build generates:

- **dist/index.html** - Entry HTML file
- **dist/assets/** - All JavaScript, CSS, and other assets with content hashes
- **dist/.vite/manifest.json** - Asset manifest for deployment and loading

Example output structure:
```
apps/sample/dist/
├── .vite/
│   └── manifest.json          # Asset manifest
├── assets/
│   ├── index.[hash].js        # Application code
│   ├── index.[hash].css       # Application styles
│   └── preact-vendor.[hash].js # Preact framework chunk
└── index.html                 # Entry point
```

#### Build Features

- **Code Splitting**: Preact is automatically split into a vendor chunk for better caching
- **Hashed Filenames**: All assets include content hashes for cache busting
- **Source Maps**: Generated for debugging production issues
- **Minification**: All code is minified using esbuild
- **Manifest Generation**: `.vite/manifest.json` maps entry points to their hashed outputs

#### Centralized Distribution

All built microfrontends are accessible through a centralized `dist/` directory at the root level:

```
dist/
├── sample/  -> symlink to apps/sample/dist/
└── test1/   -> symlink to apps/test1/dist/
```

This structure makes it easy to:
- Deploy all microfrontends from a single directory
- Serve them from a single origin in CI/CD pipelines
- Access all builds without navigating into individual app directories

Each microfrontend can be deployed independently to any static hosting service or CDN.

## Creating a New Microfrontend

Use the built-in script to create a new microfrontend:

```bash
npm run create-app my-app
```

This will:
- Copy the sample app structure
- Update package name to `@micro/my-app`
- Assign the next available port automatically
- Update all references to use your app name
- Add convenience scripts (`dev:my-app` and `build:my-app`) to root package.json

Then install dependencies and start developing:

```bash
npm install
npm run dev:my-app
```

### Manual Creation

If you prefer to create an app manually:

1. Copy the sample app:
   ```bash
   cp -r apps/sample apps/my-app
   ```

2. Update `package.json` with your app name
3. Update the port in `vite.config.ts`
4. Update titles in `index.html` and `src/app.tsx`

## Creating Shared Packages

Shared code (components, utilities, types) can be placed in the `packages/` directory:

1. Create a new package:

```bash
mkdir -p packages/shared-ui/src
```

2. Add a `package.json`:

```json
{
  "name": "@micro/shared-ui",
  "version": "1.0.0",
  "main": "./src/index.ts",
  "types": "./src/index.ts"
}
```

3. Use the shared package in your apps:

```json
{
  "dependencies": {
    "@micro/shared-ui": "*"
  }
}
```

## Available Scripts

From the root directory:

**General:**
- `npm run create-app <name>` - Create a new microfrontend app
- `npm run clean` - Remove all node_modules and dist folders from all workspaces

**Development (all apps):**
- `npm run dev` - Start all apps in development mode
- `npm run build` - Build all apps for production
- `npm run test` - Run tests across all workspaces

**Development (specific apps):**
- `npm run dev:sample` - Start sample app dev server
- `npm run dev:test1` - Start test1 app dev server
- `npm run build:sample` - Build sample app
- `npm run build:test1` - Build test1 app
- `npm run clean:sample` - Clean sample app dist and node_modules
- `npm run clean:test1` - Clean test1 app dist and node_modules

_Note: When you create a new app with `create-app`, convenience scripts are automatically added._

## Deployment

Each microfrontend builds into a standalone bundle that can be deployed independently to any static hosting service.

### Deployment Options

**Static Hosting Providers:**
- Netlify
- Vercel
- AWS S3 + CloudFront
- Azure Static Web Apps
- GitHub Pages

### Example: Deploy to CDN

1. Build the microfrontend:
   ```bash
   npm run build -w @micro/sample
   ```

2. Upload the `apps/sample/dist/` directory to your hosting service

3. Each microfrontend can be accessed independently via its deployed URL

### Using the Manifest

The generated `manifest.json` helps you dynamically load microfrontends:

```javascript
// Fetch the manifest to get actual asset URLs
const manifest = await fetch('https://cdn.example.com/sample/.vite/manifest.json');
const assets = await manifest.json();

// Load the entry point
const entryAsset = assets['index.html'];
console.log(entryAsset.file); // assets/index.[hash].js
```

This allows you to build a container application that dynamically loads microfrontends at runtime.

## Best Practices

1. **Independent Deployability**: Each microfrontend should be independently deployable
2. **Shared Dependencies**: Keep shared code in the `packages/` directory
3. **Consistent Versions**: Use the same versions of Preact across all apps
4. **Port Management**: Use different ports for each microfrontend (3001, 3002, etc.)
5. **Type Safety**: Leverage TypeScript for better developer experience
6. **Asset Manifest**: Use the generated manifest.json for dynamic loading in production
7. **CDN Deployment**: Deploy each microfrontend to a CDN for optimal performance

## Next Steps

- Set up a container/host application to orchestrate microfrontends
- Add shared component library in `packages/`
- Configure module federation for runtime integration
- Add testing setup (Vitest, Testing Library)
- Set up CI/CD pipeline
