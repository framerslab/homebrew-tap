class McpGuardrails < Formula
  desc "Deterministic GUARDS.md 1.0 stdio MCP firewall alias (mcp-guardrails)"
  homepage "https://www.guards.md/"
  version "1.3.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.4/guards-md-v1.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "43d92776f4d95770b03a895d16f7163ae4f48653ed56ce4d819abc5677bf229f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.4/guards-md-v1.3.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a4e2b81b875d38009b608017c59faf5a50dbecbde0f9133c5436f7afc031637"
    end
  end

  def install
    bin.install "mcp-guardrails"
  end

  test do
    assert_match "1.3.4", shell_output("#{bin}/mcp-guardrails --version")
  end
end
