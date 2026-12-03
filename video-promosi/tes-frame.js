/**
 * Uji renderer tanpa ffmpeg: ambil beberapa frame PNG saja.
 * node tes-frame.js video-lombalink.html 0 5 12 18 23 27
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

const [, , htmlFile, ...times] = process.argv;
const PORT = 9700 + Math.floor(Math.random() * 200);
const htmlPath = path.resolve(htmlFile);
const outDir = path.join(path.dirname(htmlPath), 'uji-frame');
fs.mkdirSync(outDir, { recursive: true });

const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

async function waitForDevtools() {
  for (let i = 0; i < 100; i++) {
    try {
      const r = await fetch(`http://127.0.0.1:${PORT}/json/version`);
      if (r.ok) return (await r.json()).webSocketDebuggerUrl;
    } catch (e) {}
    await sleep(200);
  }
  throw new Error('DevTools Edge tidak siap');
}

(async () => {
  const edge = spawn(EDGE, [
    '--headless=new', '--disable-gpu', '--hide-scrollbars', '--no-first-run',
    '--window-size=1080,1920', `--remote-debugging-port=${PORT}`,
    `--user-data-dir=${path.join(os.tmpdir(), 'edge-uji-' + PORT)}`, 'about:blank'
  ], { stdio: 'ignore' });

  const wsUrl = await waitForDevtools();
  const ws = new WebSocket(wsUrl, { perMessageDeflate: false, maxPayload: 512 * 1024 * 1024 });
  await new Promise((res, rej) => { ws.once('open', res); ws.once('error', rej); });

  let msgId = 0;
  const pending = new Map();
  ws.on('message', (raw) => {
    const m = JSON.parse(raw.toString());
    if (m.id && pending.has(m.id)) {
      const { resolve, reject } = pending.get(m.id);
      pending.delete(m.id);
      m.error ? reject(new Error(m.error.message)) : resolve(m.result);
    }
  });
  const send = (method, params, sessionId) => {
    const id = ++msgId;
    return new Promise((resolve, reject) => {
      pending.set(id, { resolve, reject });
      ws.send(JSON.stringify({ id, method, params: params || {}, sessionId }));
    });
  };

  const { targetId } = await send('Target.createTarget', { url: 'about:blank' });
  const { sessionId } = await send('Target.attachToTarget', { targetId, flatten: true });
  await send('Page.enable', {}, sessionId);
  await send('Runtime.enable', {}, sessionId);
  await send('Emulation.setDeviceMetricsOverride',
    { width: 1080, height: 1920, deviceScaleFactor: 1, mobile: true }, sessionId);

  await send('Page.navigate', { url: 'file:///' + htmlPath.replace(/\\/g, '/') }, sessionId);
  await sleep(1500);

  for (const t of times) {
    await send('Runtime.evaluate', { expression: `window.frame(${t})` }, sessionId);
    await sleep(120);
    const shot = await send('Page.captureScreenshot', { format: 'png' }, sessionId);
    const f = path.join(outDir, `t${String(t).replace('.', '_')}.png`);
    fs.writeFileSync(f, Buffer.from(shot.data, 'base64'));
    console.log('OK ' + f);
  }

  ws.close();
  edge.kill();
  process.exit(0);
})().catch((e) => { console.error('GAGAL: ' + e.message); process.exit(1); });
