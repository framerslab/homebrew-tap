class McpGuardrails < Formula
  desc "Deterministic GUARDS.md 1.0 stdio MCP firewall alias (mcp-guardrails)"
  homepage "https://www.guards.md/"
  version "1.6.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.6.2/guards-md-v1.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "9d46ee49379000d456598ef4341a4aff7bf3352d23acf486eaa1eb2986c16936"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.6.2/guards-md-v1.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5dbc66df4f3375d87d5a64b38f7babf4dac83c29d83194f29c01c5b6d586f02a"
    end
  end

  def install
    bin.install "mcp-guardrails"
  end

  test do
    assert_match "1.6.2", shell_output("#{bin}/mcp-guardrails --version")
  end
end
