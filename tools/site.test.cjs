// Run with Node, Playwright and Chrome. Set SITE_URL to test a deployment.
const { chromium } = require('playwright');
const assert = require('node:assert/strict');
const { pathToFileURL } = require('node:url');
const path = require('node:path');

async function check(page, width) {
  await page.goto(process.env.SITE_URL || pathToFileURL(path.resolve(__dirname, '../docs/index.html')).href);
  assert.equal(await page.evaluate(() => document.documentElement.scrollWidth), width);
  assert.equal(await page.locator(".brand").getAttribute("href"), "/alttp-tools/");
  const links = page.locator('a[href^="https:"]');
  assert.ok(await links.count() >= 8);
  assert.ok(await links.evaluateAll(nodes => nodes.every(a =>
    a.target === '_blank' && a.relList.contains('noopener') &&
    a.getAttribute('aria-describedby') === 'new-tab' && a.querySelector('use[href="#external-link"]'))));
  for (const world of ['Dark', 'Light']) {
    const control = page.getByRole('button', { name: world + ' World' });
    await control.press('Enter');
    assert.equal(await control.getAttribute('aria-pressed'), 'true');
    await page.locator('#map').evaluate(img => img.decode());
    assert.equal(await page.locator('#map').getAttribute('src'), world.toLowerCase() + '.webp');
  }
  await page.locator('a[href="#install"]').click();
  assert.ok(page.url().endsWith('#install'));
  assert.match(await page.locator('main').innerText(), /3322EFFC/);
  if (width === 1440) {
    const toggle = page.locator('.controls button');
    await toggle.click();
    await page.waitForFunction(() => document.querySelector('video').currentTime > 0.2);
    await page.locator('.controls select').selectOption('.5');
    await toggle.click();
    assert.deepEqual(await page.locator('video').evaluate(v => [v.paused, v.playbackRate]), [true, 0.5]);
    await page.locator('.controls input').press('End');
    await page.waitForFunction(() => document.querySelector('video').currentTime > 1);
  }
}

(async () => {
  const browser = await chromium.launch({ channel: 'chrome', args: ['--disable-gpu', '--disable-accelerated-video-decode'] });
  try {
    for (const width of [320, 390, 768, 1024, 1440]) {
      const page = await browser.newPage({ viewport: { width, height: 900 } });
      page.setDefaultTimeout(15000);
      await check(page, width);
      await page.close();
      console.log(width, 'passed');
    }
  } finally {
    await browser.close();
  }
})();
