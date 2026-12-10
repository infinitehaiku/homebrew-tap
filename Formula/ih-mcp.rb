# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.17.0/ih-mcp-macos-universal.tar.gz"
  sha256 "4b3d94e1f02b6e97dd9cd98fdce7fb159e67b25061f39b3c9a2d45fa233758cf"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.17.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "67f9228212f99ae3bf8f52a489b158f08869b4054552762fd3459192b05d62c0"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.17.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "56f38982a0f4d1ff08510690b848cb92354c6f2d833c16d018c5c7db420ef482"
    end
  end

  def install
    # The binary and its ih-release (the release it states) side by side in
    # libexec; bin holds only the link.
    libexec.install "ih-mcp"
    libexec.install "ih-release" if File.exist?("ih-release")
    bin.install_symlink libexec/"ih-mcp"
  end

  def caveats
    "Set up: ih-mcp login, then claude mcp add (see https://infinitehaiku.com/docs/connect-ai-agent)"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ih-mcp --version")
  end
end
