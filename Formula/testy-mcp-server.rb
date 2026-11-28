class TestyMcpServer < Formula
  desc "Local MCP server for TestY test management"
  homepage "https://github.com/v0hmly/testy-mcp"
  version "0.1.0-rc1"

  on_macos do
    on_arm do
      url "https://github.com/v0hmly/testy-mcp/releases/download/v0.1.0-rc1/testy-mcp-server_0.1.0-rc1_darwin_arm64.tar.gz"
      sha256 "3baf3c8df2bd13c9aace0754bf6155ce8c249eb4b61bf4e215b6ea084fd55be9"
    end
    on_intel do
      url "https://github.com/v0hmly/testy-mcp/releases/download/v0.1.0-rc1/testy-mcp-server_0.1.0-rc1_darwin_amd64.tar.gz"
      sha256 "f419a23b26eb3be47ccbfd94b0e2f7c3429adddd962189092380479736e437e7"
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
