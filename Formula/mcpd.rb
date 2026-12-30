class Mcpd < Formula
  desc "Records, scores and runs AI agents, from OpenTelemetry"
  homepage "https://mcpd.sh"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/loruorg/mcpd/releases/download/v0.4.0/mcpd-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "fdb81312a84251582cc94d48e51283b881f2d69be3eb66e2f6fcd7928b5888f1"
    end
    on_intel do
      url "https://github.com/loruorg/mcpd/releases/download/v0.4.0/mcpd-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "ec4aae36b5017c4a39f9eca21211f27a45d2124f2777deac737956286b824226"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loruorg/mcpd/releases/download/v0.4.0/mcpd-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "99b4555f579281274e68d6fa527f5407aa7e38f55506b48c52407b8d4b72705c"
    end
    on_intel do
      url "https://github.com/loruorg/mcpd/releases/download/v0.4.0/mcpd-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ad03d93599cf75434f3d1f97a3a99ccaf06073a4aaebcdb688c9ec05b0f4ac6b"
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
