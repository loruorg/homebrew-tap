class Mcpd < Formula
  desc "Records, scores and runs AI agents, from OpenTelemetry"
  homepage "https://mcpd.sh"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/loruorg/mcpd/releases/download/v0.5.1/mcpd-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "53092d83ae2cd05dc4e16142e61fde670d37b93f80f99d556867b24de6516c23"
    end
    on_intel do
      url "https://github.com/loruorg/mcpd/releases/download/v0.5.1/mcpd-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "4eb6bb7cb390b26ab036be584c42ae85a47b91c41aeda11b9e379b5089e068f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loruorg/mcpd/releases/download/v0.5.1/mcpd-0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "79816706d54757f908b869cc4a4a3d28428227883881b6897f4fc4ae37680439"
    end
    on_intel do
      url "https://github.com/loruorg/mcpd/releases/download/v0.5.1/mcpd-0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8b8575c4f7fe3a82d1990d38b9f2b916903e66ebd407d8f60222549249e853ec"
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
