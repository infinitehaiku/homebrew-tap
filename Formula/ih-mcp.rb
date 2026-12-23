# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.30.0/ih-mcp-macos-universal.tar.gz"
  sha256 "965213de54dd04d94c2899403e745b89b2e972e948e324c170ef084393cdfa2c"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.30.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "4a9dadd48e5e1a8baccf10f9eeed1b6e12ad5f4cdb0501869fe9bbcb3eecf458"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.30.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "2d12c1a7ce9d431711ee2a15bfd20cce67131b6197f85c662649363c4062d0d7"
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
