# Homebrew tap

Install TestY MCP Server on macOS (Apple Silicon or Intel) with Homebrew.

```sh
brew install v0hmly/tap/testy-mcp-server
```

Set the URL for your TestY instance and sign in.

```sh
testy-mcp-server init https://testy.example.org
testy-mcp-server login
```

Use the path printed by `command -v testy-mcp-server` as the command in your MCP client. See the [server documentation](https://github.com/v0hmly/testy-mcp/blob/v0.1.0-rc1/README.md) for the configuration format.
