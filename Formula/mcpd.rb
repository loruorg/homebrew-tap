class Mcpd < Formula
  desc "Records, scores and runs AI agents, from OpenTelemetry"
  homepage "https://mcpd.sh"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/loruorg/mcpd/releases/download/v0.2.0/mcpd-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ef91ed3891af084ff6643ea6bf6c005ecdd46d100d24a00330f65ceea5996e71"
    end
    on_intel do
      url "https://github.com/loruorg/mcpd/releases/download/v0.2.0/mcpd-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "aa34b115d3e63a6a0e7c75cad92957ff710b7f9275e7a4be2986db7e1e527c93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loruorg/mcpd/releases/download/v0.2.0/mcpd-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "80cb5b74cbe2b1189a818eae922a98d78dc0746f7f2e9e914a61fa6a50e529a9"
    end
    on_intel do
      url "https://github.com/loruorg/mcpd/releases/download/v0.2.0/mcpd-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aac938f60bf2a602cef96b8cf68d2931091894adea3b8a4fba7ec4ede25d5a26"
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
