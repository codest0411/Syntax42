import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import vm from "node:vm";

const root = path.resolve(import.meta.dirname, "..");

const dataCode = fs.readFileSync(path.join(root, "web", "data.js"), "utf8");
const sandbox = { window: {} };
vm.runInNewContext(dataCode, sandbox);

const cards = sandbox.window.SYNTAX42_CARDS;
assert.ok(Array.isArray(cards) && cards.length > 0, "SYNTAX42_CARDS should be non-empty array");

const names = new Set();
for (const entry of cards) {
  assert.ok(Array.isArray(entry) && entry.length >= 5, "Each card must have at least 5 fields");
  const [name, relPath, color, exts, code] = entry;
  assert.ok(name && !names.has(name), `Duplicate or empty language name: ${name}`);
  names.add(name);
  assert.ok(relPath.startsWith("deck/"), `Unexpected path: ${relPath}`);
  assert.ok(/^#[0-9A-Fa-f]{3,8}$/.test(color) || color === "", `Invalid color for ${name}: ${color}`);
  assert.ok(Array.isArray(exts), `Extensions must be an array for ${name}`);
  assert.ok(typeof code === "string" && code.trim().length > 0, `Empty source code for ${name}`);
}

const appCode = fs.readFileSync(path.join(root, "web", "app.js"), "utf8");
assert.ok(appCode.includes("Number.isInteger(parsed[key])"), "Saved numeric state should be validated");
assert.ok(appCode.includes("Copy unavailable"), "Clipboard failures should have visible feedback");
assert.ok(appCode.includes("function resumeTimer()"), "Question timers should resume after view changes");
assert.ok(appCode.includes("window.confirm(\"Reset all Syntax42"), "Reset should require confirmation");
assert.ok(appCode.includes("function toggleTimerPause()"), "The quiz timer should support pause and resume");
assert.ok(appCode.includes("visibilitychange"), "The quiz timer should pause when the page becomes hidden");
assert.ok(appCode.includes("aria-label"), "Choice buttons should expose accessible labels");
assert.ok(appCode.includes("modeAnswered"), "Game statistics should track mode participation");
assert.ok(appCode.includes("ArrowLeft"), "Keyboard navigation should support arrow keys");
assert.ok(appCode.includes('format: "syntax42-progress"'), "Progress backups should use a recognizable format");
assert.ok(appCode.includes("function exportProgress()"), "Players should be able to export saved progress");
assert.ok(appCode.includes("async function importProgress(file)"), "Players should be able to restore saved progress");
assert.ok(appCode.includes("normalizeState(backup.state)"), "Imported progress should use the saved-state validator");
assert.ok(appCode.includes("file.size > 1024 * 1024"), "Progress imports should reject oversized files");

const indexHtml = fs.readFileSync(path.join(root, "index.html"), "utf8");
assert.ok(indexHtml.includes("window.SYNTAX42_CARDS ="), "index.html must embed card data");
assert.ok(indexHtml.includes("Guess the Language"), "index.html must include game modes");
assert.ok(indexHtml.includes("localStorage"), "index.html must include localStorage persistence");
assert.ok(indexHtml.includes('id="export-progress-btn"'), "index.html must include progress export");
assert.ok(indexHtml.includes('id="import-progress-btn"'), "index.html must include progress import");

const gameHtml = fs.readFileSync(path.join(root, "game.html"), "utf8");
assert.ok(gameHtml.includes("web/styles.css"), "game.html must link web/styles.css");
assert.ok(gameHtml.includes("web/app.js"), "game.html must link web/app.js");
assert.ok(gameHtml.includes('class="skip-link"'), "game.html should include the keyboard skip link");
assert.ok(gameHtml.includes('id="export-progress-btn"'), "Stats view should expose progress export");
assert.ok(gameHtml.includes('id="import-progress-btn"'), "Stats view should expose progress import");
assert.ok(gameHtml.includes('id="import-progress-file"'), "Progress import should select a JSON backup");

console.log(`Web app tests passed for ${cards.length} languages.`);
