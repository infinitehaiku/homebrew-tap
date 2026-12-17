# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.23.0/ih-mcp-macos-universal.tar.gz"
  sha256 "3089c2cebe41dc73ddb5e10934818c7582197c7b9a26b985608c1a9f179a90a0"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.23.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "5c030d6ca62676284a26d07d94a6e775e6db952cf1181f0b15c2eba78657a44a"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.23.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "bbd9e2a44bd82dd21ef06e9e18916e62e36c8043b3f8f34282fecdd3b4241b03"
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
