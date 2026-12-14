import { readFile, writeFile, mkdir, cp } from 'node:fs/promises';
import path from 'node:path';
import { createRequire } from 'node:module';
import { pathToFileURL } from 'node:url';
const source = path.resolve(process.argv[2] ?? '.');
const example = path.join(source, 'examples/typescript');
const dist = path.join(source, 'www');
const requireRoot = createRequire(path.join(source, 'package.json'));
const ts = requireRoot('typescript');
const { rollup } = await import(pathToFileURL(requireRoot.resolve('rollup')));
const { nodeResolve } = requireRoot('@rollup/plugin-node-resolve');
const commonjs = requireRoot('@rollup/plugin-commonjs');
function replaceOnce(text, from, to) {
    if (text.split(from).length !== 2) throw new Error('Expected exactly one occurrence of ' + from);
    return text.replace(from, to);
}
let code = await readFile(path.join(example, 'src/index.ts'), 'utf8');
code = replaceOnce(code, 'from "../../../lib"', 'from "./library/bundle.js"');
code = replaceOnce(code, 'from "web-serial-polyfill"', 'from "./serial-polyfill.js"');
const result = ts.transpileModule(code, {
    compilerOptions: { target: ts.ScriptTarget.ES2022, module: ts.ModuleKind.ESNext },
    reportDiagnostics: true
});
if (result.diagnostics?.some(d => d.category === ts.DiagnosticCategory.Error)) throw new Error('TypeScript transpilation failed');
if (!result.outputText.includes('./library/bundle.js')) throw new Error('External library import missing');
await mkdir(dist, { recursive: true });
await writeFile(path.join(dist, 'index.js'), result.outputText);
const entry = path.join(example, 'serial-polyfill-entry.mjs');
await writeFile(entry, 'export { serial } from "web-serial-polyfill";\n');
const bundle = await rollup({
    input: entry,
    plugins: [nodeResolve({ browser: true, preferBuiltins: false }), commonjs()],
    onwarn(warning, warn) { if (warning.code === 'UNRESOLVED_IMPORT') throw new Error(warning.message); warn(warning); }
});
try { await bundle.write({ file: path.join(dist, 'serial-polyfill.js'), format: 'es', inlineDynamicImports: true }); } finally { await bundle.close(); }
let html = await readFile(path.join(example, 'src/index.html'), 'utf8');
html = replaceOnce(html, 'src="index.ts"', 'src="index.js"');
html = html.replaceAll('../assets/', './assets/');
await cp(path.join(example, 'assets'), path.join(dist, 'assets'), { recursive: true });
const assets = [
    ['https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css', 'bootstrap/dist/css/bootstrap.min.css', 'bootstrap/css/bootstrap.min.css'],
    ['https://cdn.jsdelivr.net/npm/xterm@4.19.0/css/xterm.css', 'xterm/css/xterm.css', 'xterm/css/xterm.css'],
    ['https://cdn.jsdelivr.net/npm/xterm@4.19.0/lib/xterm.min.js', 'xterm/lib/xterm.js', 'xterm/lib/xterm.js'],
    ['https://cdn.jsdelivr.net/npm/crypto-js@4.1.1/crypto-js.js', 'crypto-js/crypto-js.js', 'crypto-js/crypto-js.js']
];
const modules = path.join(example, 'node_modules');
for (const [url, src, dest] of assets) {
    const target = path.join(dist, 'vendor', dest);
    await mkdir(path.dirname(target), { recursive: true });
    await cp(path.join(modules, src), target);
    html = replaceOnce(html, url, './vendor/' + dest);
}
await cp(path.join(modules, 'bootstrap/dist/fonts'), path.join(dist, 'vendor/bootstrap/fonts'), { recursive: true });
// Bootstrap JS and jQuery are unnecessary for this example's alert close link.
for (const url of ['https://ajax.googleapis.com/ajax/libs/jquery/2.1.1/jquery.min.js', 'https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js']) {
    html = replaceOnce(html, '<script src="' + url + '"></script>', '');
}
html = replaceOnce(html, "onclick=\"$('.alert').hide()\"", "onclick=\"document.getElementById('alertDiv').style.display='none';return false\"");
html = html.replace(/<link\b[^>]*\bhref=["']https:\/\/fonts\.googleapis\.com\/css\?family=Orbitron["'][^>]*>/gi, '');
html = replaceOnce(html, '<a class="btn btn-info" href="./docs/index.html">View the API Documentation</a>', '');
if (/<(?:script|link|img|iframe|source|video|audio)\b[^>]*\b(?:src|href|srcset)\s*=\s*["'](?:https?:)?\/\//i.test(html)) throw new Error('External subresource remains');
await writeFile(path.join(dist, 'index.html'), html);
