// Writes Formula/mcpd.rb from SHA256SUMS of the latest mcpd release.
//
//   node .github/scripts/update-mcpd.mjs
//
// Standard library only. Exits 0 when the formula already matches.

import { mkdir, readFile, writeFile } from "node:fs/promises";
import { fileURLToPath } from "node:url";

const RELEASES = "https://github.com/loruorg/mcpd/releases";
const FORMULA = new URL("../../Formula/mcpd.rb", import.meta.url);
const TARGETS = [
  "aarch64-apple-darwin",
  "x86_64-apple-darwin",
  "aarch64-unknown-linux-musl",
  "x86_64-unknown-linux-musl",
];

/** The formula for a version and its SHA256SUMS. Throws when an archive is missing. Pure. */
export function renderFormula(version, sums) {
  if (!/^\d+\.\d+\.\d+$/.test(version)) {
    throw new Error(`the latest release has no version: ${version}`);
  }
  const lines = sums.split("\n").map((line) => line.trim().split(/\s+\*?/));
  const [macArm, macIntel, linuxArm, linuxIntel] = TARGETS.map((target) => {
    const name = `mcpd-${version}-${target}.tar.gz`;
    const sum = lines.find((line) => line[1] === name)?.[0];
    if (!/^[0-9a-f]{64}$/.test(sum ?? "")) {
      throw new Error(`SHA256SUMS has no ${name}`);
    }
    return `url "${RELEASES}/download/v${version}/${name}"\n      sha256 "${sum}"`;
  });
  return `class Mcpd < Formula
  desc "Records, scores and runs AI agents, from OpenTelemetry"
  homepage "https://mcpd.sh"
  license "Apache-2.0"

  on_macos do
    on_arm do
      ${macArm}
    end
    on_intel do
      ${macIntel}
    end
  end

  on_linux do
    on_arm do
      ${linuxArm}
    end
    on_intel do
      ${linuxIntel}
    end
  end

  def install
    bin.install "mcpd"
  end

  def post_install
    (var/"mcpd").mkpath
  end

  service do
    run [opt_bin/"mcpd", "serve", "--data", var/"mcpd/mcpd.db"]
    keep_alive true
    working_dir var/"mcpd"
    log_path var/"log/mcpd.log"
    error_log_path var/"log/mcpd.log"
  end

  test do
    port = free_port
    pid = spawn bin/"mcpd", "serve", "--listen", "127.0.0.1:#{port}", "--data", testpath/"mcpd.db"
    begin
      sleep 5
      assert_match version.to_s, shell_output("curl -s http://127.0.0.1:#{port}/healthz")
    ensure
      Process.kill "TERM", pid
      Process.wait pid
    end
  end
end
`;
}

async function get(url) {
  const response = await fetch(url, { redirect: "follow" });
  if (!response.ok) throw new Error(`${url}: HTTP ${response.status}`);
  return response;
}

async function main() {
  const version = (await get(`${RELEASES}/latest`)).url.split("/v").pop();
  const sums = await (await get(`${RELEASES}/download/v${version}/SHA256SUMS`)).text();
  const formula = renderFormula(version, sums);
  if ((await readFile(FORMULA, "utf8").catch(() => "")) === formula) {
    console.log(`Formula/mcpd.rb is current at ${version}.`);
    return;
  }
  await mkdir(new URL(".", FORMULA), { recursive: true });
  await writeFile(FORMULA, formula);
  console.log(`Formula/mcpd.rb now names ${version}.`);
}

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  main().catch((error) => {
    console.error(error.message);
    process.exit(1);
  });
}
