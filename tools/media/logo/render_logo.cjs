// Rendert logo.svg mit Chromium (Playwright) zu PNG. Aufruf: node tools/media/logo/render_logo.cjs tools/media/logo/logo.svg docs/mentor/curseforge/logo-1024.png
const { chromium } = require('playwright');
const fs = require('fs');
(async () => {
  const [svgPath, out] = process.argv.slice(2);
  const svg = fs.readFileSync(svgPath, 'utf8');
  const b = await chromium.launch(); const p = await b.newPage({ viewport: { width: 1024, height: 1024 }, deviceScaleFactor: 1 });
  await p.setContent(`<html><body style="margin:0;background:transparent">${svg}</body></html>`);
  await p.locator('svg').first().screenshot({ path: out, omitBackground: true });
  await b.close();
})();
