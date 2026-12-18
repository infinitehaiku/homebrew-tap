# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.24.0/ih-mcp-macos-universal.tar.gz"
  sha256 "a73fee5664598bfcfc8386b3696a7b7a4c70e5cdd473ad338f43e4462b16e54a"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.24.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "8f2b8baadc00a99a22218ea85a395d55cd898f15b42a4ca4d0e2c63bc9a99d7f"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.24.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "3c0827cc859ff2472da68e6b0226c5720eb0f371c9b5beecce94b449e153b22d"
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
