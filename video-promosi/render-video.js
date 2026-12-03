/**
 * Render video promosi dari HTML animasi (9:16) jadi MP4.
 *
 * Cara kerja:
 *   1. Buka HTML di Edge headless lewat DevTools protocol.
 *   2. Setiap frame: panggil window.frame(t) lalu screenshot PNG.
 *   3. Gabungkan PNG jadi MP4 pakai ffmpeg.
 *
 * Pakai:
 *   node render-video.js video-lombalink.html siap-post/lombalink-promo.mp4 28 30
 *   node render-video.js video-kantinkilat.html siap-post/kantinkilat-promo.mp4 25 30
 *
 * Opsi lingkungan:
 *   RENDER_W=1080 RENDER_H=1920   ukuran render (default 720x1280, cukup untuk Reels)
 *   RENDER_WORKERS=2              jumlah tab paralel
 *   RENDER_RESUME=1               lanjutkan dari frame yang sudah ada
 *   RENDER_KEEP=1                 simpan folder frame
 */
const { spawn } = require('child_process');
const fs = require('fs');
const path = require('path');
const os = require('os');
const WebSocket = require('ws');

const EDGE = [
  'C:\\Program Files (x86)\\Microsoft\\Edge\\Application\\msedge.exe',
  'C:\\Program Files\\Microsoft\\Edge\\Application\\msedge.exe'
].find((p) => fs.existsSync(p));

const [, , htmlFile, outFile, durArg, fpsArg] = process.argv;
const DUR = parseFloat(durArg || '28');
const FPS = parseInt(fpsArg || '30', 10);
const W = parseInt(process.env.RENDER_W || '720', 10);
const H = parseInt(process.env.RENDER_H || '1280', 10);
const WORKERS = Math.max(1, parseInt(process.env.RENDER_WORKERS || '2', 10));
const RESUME = process.env.RENDER_RESUME === '1';
const FRAME_TIMEOUT = 20000;
const PORT = 9500 + Math.floor(Math.random() * 400);

function fail(msg) {
  console.error('GAGAL: ' + msg);
  process.exit(1);
}

if (!EDGE) fail('Microsoft Edge tidak ditemukan.');
if (!htmlFile || !outFile) fail('Pakai: node render-video.js <html> <out.mp4> <durasi> <fps>');

const htmlPath = path.resolve(htmlFile);
const outPath = path.resolve(outFile);
const frameDir = path.join(path.dirname(outPath), 'frames-' + path.basename(outPath, '.mp4'));
const totalFrames = Math.round(DUR * FPS);
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const frameFile = (i) => path.join(frameDir, `f${String(i).padStart(5, '0')}.png`);

fs.mkdirSync(path.dirname(outPath), { recursive: true });
if (!RESUME) fs.rmSync(frameDir, { recursive: true, force: true });
fs.mkdirSync(frameDir, { recursive: true });

async function waitForDevtools() {
  for (let i = 0; i < 150; i++) {
    try {
      const r = await fetch(`http://127.0.0.1:${PORT}/json/version`);
      if (r.ok) return (await r.json()).webSocketDebuggerUrl;
    } catch (e) { /* belum siap */ }
    await sleep(200);
  }
  throw new Error('DevTools Edge tidak siap (port ' + PORT + ')');
}

function makeClient(ws, defaultTimeout) {
  let id = 0;
  const pending = new Map();
  ws.on('message', (raw) => {
    const m = JSON.parse(raw.toString());
    if (m.id && pending.has(m.id)) {
      const { resolve, reject } = pending.get(m.id);
      pending.delete(m.id);
      m.error ? reject(new Error(m.error.message)) : resolve(m.result);
    }
  });
  return (method, params, sessionId, timeoutMs) => {
    const msgId = ++id;
    const limit = timeoutMs || defaultTimeout || FRAME_TIMEOUT;
    return new Promise((resolve, reject) => {
      const timer = setTimeout(() => {
        pending.delete(msgId);
        reject(new Error('timeout ' + method));
      }, limit);
      pending.set(msgId, {
        resolve: (v) => { clearTimeout(timer); resolve(v); },
        reject: (e) => { clearTimeout(timer); reject(e); }
      });
      ws.send(JSON.stringify({ id: msgId, method, params: params || {}, sessionId }));
    });
  };
}

async function openWorker(send, url) {
  const { targetId } = await send('Target.createTarget', { url: 'about:blank' }, undefined, 60000);
  const { sessionId } = await send('Target.attachToTarget', { targetId, flatten: true }, undefined, 60000);
  await send('Page.enable', {}, sessionId, 90000);
  await send('Runtime.enable', {}, sessionId, 90000);
  await send('Emulation.setDeviceMetricsOverride',
    { width: W, height: H, deviceScaleFactor: 1, mobile: true }, sessionId, 60000);
  await send('Page.navigate', { url }, sessionId, 90000);
  return { sessionId, targetId };
}

async function main() {
  const edge = spawn(EDGE, [
    '--headless=new',
    '--disable-gpu',
    '--hide-scrollbars',
    '--no-first-run',
    '--no-default-browser-check',
    '--disable-extensions',
    '--disable-background-timer-throttling',
    '--disable-renderer-backgrounding',
    `--window-size=${W},${H}`,
    `--remote-debugging-port=${PORT}`,
    `--user-data-dir=${path.join(os.tmpdir(), 'edge-render-' + PORT)}`,
    'about:blank'
  ], { stdio: 'ignore' });

  const wsUrl = await waitForDevtools();
  const ws = new WebSocket(wsUrl, { perMessageDeflate: false, maxPayload: 512 * 1024 * 1024 });
  await new Promise((res, rej) => { ws.once('open', res); ws.once('error', rej); });
  const send = makeClient(ws, FRAME_TIMEOUT);

  const url = 'file:///' + htmlPath.replace(/\\/g, '/');
  const queue = [];
  for (let i = 0; i < totalFrames; i++) {
    if (RESUME && fs.existsSync(frameFile(i)) && fs.statSync(frameFile(i)).size > 1000) continue;
    queue.push(i);
  }

  console.log(`Render ${path.basename(htmlPath)} → ${W}x${H}, ${queue.length}/${totalFrames} frame @ ${FPS}fps, ${WORKERS} worker`);
  if (!queue.length) { console.log('Semua frame sudah ada, lanjut gabung MP4.'); }

  await sleep(1500);
  const workers = [];
  for (let w = 0; w < WORKERS; w++) workers.push(await openWorker(send, url));
  await sleep(1500);

  const probe = await send('Runtime.evaluate', {
    expression: 'typeof window.frame === "function"', returnByValue: true
  }, workers[0].sessionId, 60000);
  if (!probe.result.value) fail('window.frame tidak ada di ' + htmlPath);

  let cursor = 0;
  let done = 0;
  let errors = 0;
  const started = Date.now();

  async function drain(worker) {
    while (cursor < queue.length) {
      const idx = queue[cursor++];
      const t = idx / FPS;
      try {
        await send('Runtime.evaluate', { expression: `window.frame(${t.toFixed(4)})` }, worker.sessionId);
        const shot = await send('Page.captureScreenshot', { format: 'png' }, worker.sessionId);
        fs.writeFileSync(frameFile(idx), Buffer.from(shot.data, 'base64'));
        done++;
        if (done % 20 === 0) {
          const fpsNow = done / ((Date.now() - started) / 1000);
          const sisa = Math.round((queue.length - done) / Math.max(fpsNow, 0.1));
          process.stdout.write(`  ${done}/${queue.length} frame (${fpsNow.toFixed(1)} fps, sisa ~${sisa}s)\n`);
        }
      } catch (e) {
        errors++;
        // worker macet → buka tab baru dan ulangi frame ini
        try { await send('Target.closeTarget', { targetId: worker.targetId }); } catch (_) {}
        const fresh = await openWorker(send, url);
        worker.sessionId = fresh.sessionId;
        worker.targetId = fresh.targetId;
        await sleep(1200);
        queue.push(idx);
      }
    }
  }

  await Promise.all(workers.map(drain));

  ws.close();
  edge.kill();
  await sleep(500);

  const missing = [];
  for (let i = 0; i < totalFrames; i++) {
    if (!fs.existsSync(frameFile(i)) || fs.statSync(frameFile(i)).size < 1000) missing.push(i);
  }
  if (missing.length) fail(`masih ada ${missing.length} frame kosong (contoh: ${missing.slice(0, 5).join(', ')}). Jalankan ulang dengan RENDER_RESUME=1.`);

  console.log(`Frame lengkap (${errors} kali retry). Menggabungkan jadi MP4...`);
  await new Promise((resolve, reject) => {
    const ff = spawn('ffmpeg', [
      '-y', '-loglevel', 'error',
      '-framerate', String(FPS),
      '-i', path.join(frameDir, 'f%05d.png'),
      '-vf', 'scale=1080:1920:flags=lanczos',
      '-c:v', 'libx264',
      '-preset', 'medium',
      '-pix_fmt', 'yuv420p',
      '-crf', '20',
      '-movflags', '+faststart',
      outPath
    ], { stdio: 'inherit' });
    ff.on('exit', (code) => (code === 0 ? resolve() : reject(new Error('ffmpeg exit ' + code))));
    ff.on('error', reject);
  });

  if (process.env.RENDER_KEEP !== '1') fs.rmSync(frameDir, { recursive: true, force: true });
  const size = (fs.statSync(outPath).size / 1024 / 1024).toFixed(2);
  console.log(`SELESAI: ${outPath} (${size} MB)`);
}

main().catch((e) => fail(e.message));
