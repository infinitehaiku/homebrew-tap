# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.18.0/ih-mcp-macos-universal.tar.gz"
  sha256 "cda22c47a2e4af39879afb68a63b6c077c41e0c9c7f18b6511e22a2a037a904a"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.18.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "aebb678f3def38d8b93d5de03ef79044f5b0f33aed34ada869b536fe499d9e7e"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.18.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "7d6bc1601ca0ef4747fa41617d6ad5b1d34394a1e8ddadbfb41c5f2f7c071cb7"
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
