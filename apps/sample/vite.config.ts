import { defineConfig } from 'vite';
import preact from '@preact/preset-vite';

export default defineConfig({
  plugins: [preact()],
  server: {
    port: 3001,
    strictPort: true,
  },
  build: {
    outDir: 'dist',
    sourcemap: true,
    manifest: true,
    emptyOutDir: true,
    rollupOptions: {
      output: {
        manualChunks: {
          'preact-vendor': ['preact', 'preact/hooks'],
        },
        entryFileNames: 'assets/[name].[hash].js',
        chunkFileNames: 'assets/[name].[hash].js',
        assetFileNames: 'assets/[name].[hash].[ext]',
      },
    },
    cssCodeSplit: true,
    minify: 'esbuild',
  },
});
