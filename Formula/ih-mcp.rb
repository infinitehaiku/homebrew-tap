# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.14.0/ih-mcp-macos-universal.tar.gz"
  sha256 "0a3d2bd8eb759c334361ebb669d44f3180e2bde310427d61cc4a3070a4cb7d8e"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.14.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "dc8e95b25baef609d618d4a9b3cb88c5bafe95d4b9b54cae29f02473a8f97d93"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.14.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "ed736bfbd1a628f5cf55435f1971e616e00b63c245c9b156c8cb5858d425473f"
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
