# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.15.0/ih-mcp-macos-universal.tar.gz"
  sha256 "d09119c699de962c69167496a008aaa3004514b6cd0c4b5a2008d3699b9808d4"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.15.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "849514d2749c53f27b233d0e0a2cb12c7d51fa52b97bab364173c44f1aab6023"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.15.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "b249d3a619685bef6c1d782576428e9befb90640fa9e9f29a3f33f6848a3db53"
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
