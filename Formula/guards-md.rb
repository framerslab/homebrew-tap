class GuardsMd < Formula
  desc "Deterministic GUARDS.md 1.0 CLI and stdio MCP firewall"
  homepage "https://www.guards.md/"
  version "1.5.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.5.3/guards-md-v1.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "75f8f21f6b9a097cebac1133b1a3ba64adf4d1168056c39da781518261962b06"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.5.3/guards-md-v1.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b6f924a0bc7d4da40658871096d6c534d93ee2d22dc3dce41ca169dd2443fea"
    end
  end

  def install
    bin.install "guards-md"
    bin.install "mcp-guards"
  end

  test do
    assert_match "1.5.3", shell_output("#{bin}/guards-md --version")
  end
end
