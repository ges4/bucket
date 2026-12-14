import http from 'node:http';
import { createReadStream, existsSync } from 'node:fs';
import { realpath, stat, readFile } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { spawn } from 'node:child_process';

const base = await realpath(path.dirname(fileURLToPath(import.meta.url)));
const host = '127.0.0.1';
const args = process.argv.slice(2);
let port = 8765;
let open = true;
for (let i = 0; i < args.length; i++) {
    if (args[i] === '--no-browser') open = false;
    else if (args[i] === '--port') {
        const value = args[++i];
        if (!/^\d+$/.test(value ?? '') || Number(value) < 1 || Number(value) > 65535) throw new Error('Invalid port');
        port = Number(value);
    } else if (args[i] === '--help') {
        console.log('esptool-js-server [--port 8765] [--no-browser]\nStop with Ctrl+C.');
        process.exit(0);
    } else throw new Error('Unknown option: ' + args[i]);
}
const app = JSON.parse(await readFile(path.join(base, 'package.json'), 'utf8'));
const library = path.resolve(base, '..', '..', 'esptool-js', 'current');
const meta = JSON.parse(await readFile(path.join(library, 'package.json'), 'utf8'));
if (meta.name !== 'esptool-js' || meta.version !== app.version) throw new Error('Server requires esptool-js ' + app.version + '; update both packages together.');
const libraryBundle = await readFile(path.join(library, 'bundle.js'));
if (!libraryBundle.length) throw new Error('Library bundle is empty');
const root = await realpath(path.join(base, 'www'));
const origin = 'http://' + host + ':' + port;
const mime = {
    '.html': 'text/html; charset=utf-8', '.js': 'text/javascript; charset=utf-8',
    '.mjs': 'text/javascript; charset=utf-8', '.css': 'text/css; charset=utf-8',
    '.json': 'application/json', '.map': 'application/json', '.png': 'image/png',
    '.svg': 'image/svg+xml', '.ico': 'image/x-icon', '.woff': 'font/woff',
    '.woff2': 'font/woff2', '.ttf': 'font/ttf', '.eot': 'application/vnd.ms-fontobject'
};
const headers = {
    'Content-Security-Policy': "default-src 'self'; script-src 'self' 'unsafe-inline'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; font-src 'self' data:; connect-src 'self'; worker-src 'self' blob:; object-src 'none'; base-uri 'none'; frame-ancestors 'none'; form-action 'none'",
    'X-Content-Type-Options': 'nosniff', 'Referrer-Policy': 'no-referrer',
    'Cache-Control': 'no-store', 'Cross-Origin-Resource-Policy': 'same-origin',
    'Permissions-Policy': 'serial=(self), usb=(self)'
};
function fail(res, status, message) {
    res.writeHead(status, { ...headers, 'Content-Type': 'text/plain; charset=utf-8' });
    res.end(message);
}
const server = http.createServer(async (req, res) => {
    try {
        if (req.headers.host !== host + ':' + port) return fail(res, 403, 'Invalid Host');
        if (req.headers['sec-fetch-site'] === 'cross-site') return fail(res, 403, 'Cross-site request denied');
        if (!['GET', 'HEAD'].includes(req.method)) return fail(res, 405, 'Method not allowed');
        const pathname = decodeURIComponent(req.url.split('?')[0]);
        if (!pathname.startsWith('/') || pathname.includes('\\') || pathname.includes(':') || pathname.includes('\0') || pathname.split('/').some(s => s === '..' || s.startsWith('.'))) return fail(res, 400, 'Invalid path');
        if (pathname === '/library/bundle.js') {
            res.writeHead(200, { ...headers, 'Content-Type': mime['.js'], 'Content-Length': libraryBundle.length });
            return res.end(req.method === 'HEAD' ? undefined : libraryBundle);
        }
        let candidate = path.join(root, pathname === '/' ? 'index.html' : pathname.slice(1));
        let info = await stat(candidate);
        if (info.isDirectory()) { candidate = path.join(candidate, 'index.html'); info = await stat(candidate); }
        const actual = await realpath(candidate);
        const rel = path.relative(root, actual);
        if (rel === '..' || rel.startsWith('..' + path.sep) || path.isAbsolute(rel) || !info.isFile()) return fail(res, 403, 'Access denied');
        res.writeHead(200, { ...headers, 'Content-Type': mime[path.extname(actual).toLowerCase()] ?? 'application/octet-stream', 'Content-Length': info.size });
        if (req.method === 'HEAD') return res.end();
        const stream = createReadStream(actual);
        stream.on('error', () => res.destroy());
        stream.pipe(res);
    } catch (error) {
        if (res.headersSent) return res.destroy();
        fail(res, ['ENOENT', 'ENOTDIR'].includes(error.code) ? 404 : error instanceof URIError ? 400 : 500, 'Request failed');
    }
});
server.on('error', error => {
    console.error(error.code === 'EADDRINUSE' ? 'Port ' + port + ' already in use.' : error.message);
    process.exitCode = 1;
});
server.listen(port, host, () => {
    console.log('ESP Tool: ' + origin + '/\nOpen in Microsoft Edge or Google Chrome. Press Ctrl+C to stop.');
    if (!open || process.platform !== 'win32') return;
    const roots = [process.env['ProgramFiles(x86)'], process.env.ProgramFiles, process.env.LOCALAPPDATA].filter(Boolean);
    const browser = roots.flatMap(p => [path.join(p, 'Microsoft', 'Edge', 'Application', 'msedge.exe'), path.join(p, 'Google', 'Chrome', 'Application', 'chrome.exe')]).find(existsSync);
    if (browser) {
        const child = spawn(browser, [origin + '/'], { detached: true, stdio: 'ignore' });
        child.on('error', () => console.error('Could not open browser. Open URL manually.'));
        child.unref();
    }
});
for (const signal of ['SIGINT', 'SIGTERM']) process.on(signal, () => {
    server.close(() => process.exit(0));
    server.closeAllConnections();
});
