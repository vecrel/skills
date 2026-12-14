const assert = require("node:assert/strict");
const {chromium} = require(process.env.PLAYWRIGHT_PATH || "playwright");
const probe = require("../skills/realtime-data-ui/scripts/observe-table.cjs");
async function main() {
  const browser = await chromium.launch();
  try {
    await Promise.all(["stable", "shifted", "inconclusive"].map(async expected => {
      const page = await browser.newPage();
      await page.setContent('<table id="live" style="width:600px;table-layout:fixed"><thead><tr><th style="width:160px"><button>Sort</button></th><th>Total</th></tr></thead><tbody><tr><td>Example</td><td>0</td></tr></tbody></table>');
      await page.locator("button").focus();
      if (expected !== "inconclusive") await page.evaluate(bad => {
        let tick = 0;
        setInterval(() => {
          if (bad) {
            const table = document.querySelector("table");
            table.replaceWith(table.cloneNode(true));
            document.querySelector("th").style.width = tick % 2 ? "160px" : "240px";
          }
          document.querySelector("td:last-child").textContent = String(++tick);
        }, 180);
      }, expected === "shifted");
      const result = await page.evaluate(probe, {selector:"#live", durationMs:Number(process.env.DURATION_MS || 1600)});
      console.log(expected, result);
      assert.equal(result.geometry, expected);
      assert.equal(result.tableReplaced, expected === "shifted");
      assert.equal(result.focusLost, expected === "shifted");
      assert.equal(result.firstRowDetached, expected === "shifted");
      await page.close();
    }));
  } finally { await browser.close(); }
}
main().catch(error => {console.error(error); process.exitCode = 1;});
