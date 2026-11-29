class ScrivenerMcp < Formula
  desc "MCP server connecting Scrivener to Claude and other AI assistants"
  homepage "https://github.com/writerslogic/scrivener-mcp"
  url "https://registry.npmjs.org/scrivener-mcp/-/scrivener-mcp-0.15.2.tgz"
  sha256 "39fc93eb7c4d3c457bf38a5987ff521f37c851cd0384b5339ea0a5430eedec24"
  license "AGPL-3.0-only"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  def caveats
    <<~EOS
      To connect Scrivener MCP to your AI apps, run:
        scrivener-setup
    EOS
  end

  test do
    request = {
      jsonrpc: "2.0",
      id:      1,
      method:  "initialize",
      params:  {
        protocolVersion: "2025-06-18",
        capabilities:    {},
        clientInfo:      { name: "brew-test", version: "1.0" },
      },
    }
    output = pipe_output(bin/"scrivener-mcp", "#{JSON.generate(request)}\n", 0)
    assert_match "\"name\":\"scrivener-mcp\"", output
    assert_match "\"version\":\"#{version}\"", output
    assert_match "connect Scrivener MCP", shell_output("#{bin}/scrivener-setup --help 2>&1")
  end
end
