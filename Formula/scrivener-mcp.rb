class ScrivenerMcp < Formula
  desc "MCP server connecting Scrivener to Claude and other AI assistants"
  homepage "https://github.com/writerslogic/scrivener-mcp"
  url "https://registry.npmjs.org/scrivener-mcp/-/scrivener-mcp-0.15.3.tgz"
  sha256 "6393d1764d0aecc768c6444513f32681445292cc334a176fec57dcb3303ca950"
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
