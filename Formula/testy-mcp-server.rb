class TestyMcpServer < Formula
  desc "Local MCP server for TestY test management"
  homepage "https://github.com/v0hmly/testy-mcp"
  version "0.1.0-RC3"

  on_macos do
    on_arm do
      url "https://github.com/v0hmly/testy-mcp/releases/download/v0.1.0-RC3/testy-mcp-server_0.1.0-RC3_darwin_arm64.tar.gz"
      sha256 "5f1addc0223c0eab32ee285d92f6a87e5d338b768f9935cabaca12aa3311fc71"
    end
    on_intel do
      url "https://github.com/v0hmly/testy-mcp/releases/download/v0.1.0-RC3/testy-mcp-server_0.1.0-RC3_darwin_amd64.tar.gz"
      sha256 "3b3c0c319cbbb5c98d0ddfaa61beddcf2f7fe304de97dff03db5001fcc49bffd"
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
