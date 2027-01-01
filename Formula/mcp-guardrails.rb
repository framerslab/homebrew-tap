class McpGuardrails < Formula
  desc "Deterministic GUARDS.md 1.0 stdio MCP firewall alias (mcp-guardrails)"
  homepage "https://www.guards.md/"
  version "1.5.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.5.2/guards-md-v1.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "8d79051a5a32c0d89549c1ca53185f283bc5e8826d0688369bd98a08e090f554"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.5.2/guards-md-v1.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "45eafbe6a44c2d2067c45b6e8ff8bb9013231b33b563aa7c75cfa27b63021fd8"
    end
  end

  def install
    bin.install "mcp-guardrails"
  end

  test do
    assert_match "1.5.2", shell_output("#{bin}/mcp-guardrails --version")
  end
end
