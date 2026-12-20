# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.25.1/ih-mcp-macos-universal.tar.gz"
  sha256 "213158df03dded2632f6169d27d200229962999299dfa7ac7cdbb821f7fcd158"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.25.1/ih-mcp-linux-x86_64.tar.gz"
      sha256 "e46ebef9ea5d30442aa3a8ce906fea6601386d9cbb00c2f516fe78fb54722ba7"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.25.1/ih-mcp-linux-arm64.tar.gz"
      sha256 "6ddd90d7c3feae72003bab7ee6b94ea8ad49bce970cf77b6e97b8934316bcfe0"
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
