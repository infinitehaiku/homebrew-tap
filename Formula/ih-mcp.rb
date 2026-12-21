# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.26.0/ih-mcp-macos-universal.tar.gz"
  sha256 "d8e3f536211128e10cac44736c618d45a28276336d20fa8770d8f9e2f9cf4364"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.26.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "4a05abb8a826eaf8261e5dfbe2cfecf7f7827bfe2c54aad6e7b50f676fd7853d"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.26.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "ba5c494676e00e5ff0aac88802f637b201748131d4aaa498d9e4eac0f95c7abb"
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
