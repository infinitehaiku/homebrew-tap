# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.20.0/ih-mcp-macos-universal.tar.gz"
  sha256 "167ad66b5c8894d1ce39d87ba836317abd39115ed0af6da52ad16e3dfcd14f44"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.20.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "876210f66b86c5f7c8070cd8d742f1ca8e77ba0b81a8b22788f7054dc94bb7ca"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.20.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "2cf85a6c0f798d1e7573b38aa10fcf6b274aa1463ac26c6498b982ab473cca8c"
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
