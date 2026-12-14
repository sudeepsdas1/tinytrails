import { build } from 'esbuild';
import fs from 'fs';
fs.rmSync('www', { recursive: true, force: true }); fs.mkdirSync('www/fonts', { recursive: true });
await build({ entryPoints: ['src/main.js'], bundle: true, minify: true, format: 'iife', target: ['chrome90'], outfile: 'www/app.js' });
fs.copyFileSync('src/index.html', 'www/index.html'); fs.copyFileSync('src/styles.css', 'www/styles.css');
const F = 'node_modules/@fontsource';
for (const w of [500, 600, 700]) fs.copyFileSync(`${F}/fredoka/files/fredoka-latin-${w}-normal.woff2`, `www/fonts/fredoka-${w}.woff2`);
for (const w of [400, 700, 800]) fs.copyFileSync(`${F}/nunito/files/nunito-latin-${w}-normal.woff2`, `www/fonts/nunito-${w}.woff2`);
console.log('built', fs.statSync('www/app.js').size, 'bytes');
