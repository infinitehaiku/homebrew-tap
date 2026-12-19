# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.25.0/ih-mcp-macos-universal.tar.gz"
  sha256 "7d844f6dd63363bd067ac010cfe16c62c16cbe5e933bd3ea802424928b218941"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.25.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "405de5705348e24237f2bf7f2311ad267d20c93c2d5f948b556fc422dedb3f81"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.25.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "35118742bec2a142c0099d45e304b596d8ceb3dfb95c07899b232b9d6efd31ea"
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
