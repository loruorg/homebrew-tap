import assert from "node:assert/strict";
import test from "node:test";

import { renderFormula } from "./update-mcpd.mjs";

const targets = [
  "aarch64-apple-darwin",
  "x86_64-apple-darwin",
  "aarch64-unknown-linux-musl",
  "x86_64-unknown-linux-musl",
];
const sums = targets.map((t, i) => `${String(i).repeat(64)}  mcpd-1.2.3-${t}.tar.gz`).join("\n");

test("the formula names each archive with its own sum", () => {
  const formula = renderFormula("1.2.3", sums);
  targets.forEach((target, i) => {
    assert.ok(
      formula.includes(`mcpd-1.2.3-${target}.tar.gz"\n      sha256 "${String(i).repeat(64)}"`),
      target,
    );
  });
});

test("a release without one of the archives is refused", () => {
  assert.throws(() => renderFormula("1.2.3", sums.split("\n").slice(1).join("\n")), /aarch64-apple-darwin/);
  assert.throws(() => renderFormula("latest", sums), /no version/);
});
