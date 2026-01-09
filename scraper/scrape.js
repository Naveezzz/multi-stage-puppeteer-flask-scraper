const puppeteer = require("puppeteer");
const fs = require("fs");

(async () => {
  const url = process.env.SCRAPE_URL;

  if (!url) {
    console.error("❌ SCRAPE_URL environment variable is not set.");
    process.exit(1);
  }

  console.log(`🔍 Scraping URL: ${url}`);

  const browser = await puppeteer.launch({
    headless: true,
    executablePath: "/usr/bin/chromium",
    args: [
      "--no-sandbox",
      "--disable-setuid-sandbox",
      "--disable-dev-shm-usage"
    ]
  });

  const page = await browser.newPage();
  await page.goto(url, { waitUntil: "domcontentloaded" });

  const data = await page.evaluate(() => {
    const title = document.title;
    const firstHeading = document.querySelector("h1")
      ? document.querySelector("h1").innerText
      : null;

    return {
      title,
      firstHeading
    };
  });

  await browser.close();

  fs.writeFileSync(
    "/output/scraped_data.json",
    JSON.stringify(data, null, 2)
  );

  console.log("✅ Scraping completed. Data saved to scraped_data.json");
})();
