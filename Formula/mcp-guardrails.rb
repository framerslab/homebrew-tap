class McpGuardrails < Formula
  desc "Deterministic GUARDS.md 1.0 stdio MCP firewall alias (mcp-guardrails)"
  homepage "https://www.guards.md/"
  version "1.5.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.5.0/guards-md-v1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "8fb9ffc433daa90719d0bc46a3180abb8379d83f9a7b2eb7e57cc1d92860353a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.5.0/guards-md-v1.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "134bf86f92c223b1aba46e056a3f0d3fcbe716bc0f6424548429b48bdacc5f4e"
    end
  end

  def install
    bin.install "mcp-guardrails"
  end

  test do
    assert_match "1.5.0", shell_output("#{bin}/mcp-guardrails --version")
  end
end
