class GuardsMd < Formula
  desc "Deterministic GUARDS.md 1.0 CLI and stdio MCP firewall"
  homepage "https://www.guards.md/"
  version "1.5.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.5.1/guards-md-v1.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "a52227ea8ea745732608efe660e5a274bba309685483b8d38fa7bb31f2036883"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.5.1/guards-md-v1.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c0dfd92673a1a3ed6b84123aec3ffdd6ac6f92e166fcc530eca76b550d9094f"
    end
  end

  def install
    bin.install "guards-md"
    bin.install "mcp-guards"
  end

  test do
    assert_match "1.5.1", shell_output("#{bin}/guards-md --version")
  end
end
