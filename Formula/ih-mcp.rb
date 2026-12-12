# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.18.1/ih-mcp-macos-universal.tar.gz"
  sha256 "8ad80e3c02e20795731412dcb0f07fd5d496ead9fef8c4351c198b9e27270fe2"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.18.1/ih-mcp-linux-x86_64.tar.gz"
      sha256 "8c3a9c5061a6a77f8715c5b74c8fcddfad29a3942a93c922be382234348614d7"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.18.1/ih-mcp-linux-arm64.tar.gz"
      sha256 "e13d08e0e61efe9b733cdfd5a7ca5bcfddabf8e05d645335d7e0e3fe5fb36e17"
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
