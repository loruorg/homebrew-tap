class Mcpd < Formula
  desc "Records, scores and runs AI agents, from OpenTelemetry"
  homepage "https://mcpd.sh"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/loruorg/mcpd/releases/download/v0.5.0/mcpd-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "f0cac7d4f9d0cb6f7778043761f4d6c94a7145c405e79b0b221a2ef0f91d55a0"
    end
    on_intel do
      url "https://github.com/loruorg/mcpd/releases/download/v0.5.0/mcpd-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "416637a66279083c9cb38673fe324f2dd7e04aa2a3c31242998231b16283924e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loruorg/mcpd/releases/download/v0.5.0/mcpd-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6903ece6166b7ec09f9b021374cc363f9294b0920184bc33c931b3e7f6764b8f"
    end
    on_intel do
      url "https://github.com/loruorg/mcpd/releases/download/v0.5.0/mcpd-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "beecc9a8f727ebff1f0ddcaf0434ac0f5587001d625f59c5a10740cfe797ae33"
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
