class McpGuardrails < Formula
  desc "Deterministic GUARDS.md 1.0 stdio MCP firewall alias (mcp-guardrails)"
  homepage "https://www.guards.md/"
  version "1.4.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.4.0/guards-md-v1.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "a850cdf535eace92a02b6f0c2ef4db9105251dcea893b65a7623e6db44161986"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.4.0/guards-md-v1.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3bb9f2c339a688daae3781349e98ed06cef9f497b77ed0404eb62e8a37eaae7d"
    end
  end

  def install
    bin.install "mcp-guardrails"
  end

  test do
    assert_match "1.4.0", shell_output("#{bin}/mcp-guardrails --version")
  end
end
