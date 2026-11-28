class TestyMcpServer < Formula
  desc "Local MCP server for TestY test management"
  homepage "https://github.com/v0hmly/testy-mcp"
  version "0.1.0-RC2"

  on_macos do
    on_arm do
      url "https://github.com/v0hmly/testy-mcp/releases/download/v0.1.0-RC2/testy-mcp-server_0.1.0-RC2_darwin_arm64.tar.gz"
      sha256 "0f848dd552880e770d62b11aab622306488e5baf81331f5fad4f9a988c66455c"
    end
    on_intel do
      url "https://github.com/v0hmly/testy-mcp/releases/download/v0.1.0-RC2/testy-mcp-server_0.1.0-RC2_darwin_amd64.tar.gz"
      sha256 "f249c78943740d9af5d28d0c7489da84d590845637dbb6b0244037a88dd37b64"
    end
  end

  depends_on :macos

  def install
    bin.install "testy-mcp-server"
  end

  test do
    ENV["TESTY_CONFIG_DIR"] = (testpath/"config").to_s
    system bin/"testy-mcp-server", "init", "https://TESTY.EXAMPLE.ORG/testy/"
    config = JSON.parse((testpath/"config/config.json").read)
    assert_equal "https://testy.example.org/testy", config.fetch("base_url")
    refute config.key?("credential_id")
    assert_match "TestY login is required; run testy-mcp-server login",
                 shell_output("#{bin}/testy-mcp-server 2>&1", 1)
  end
end
