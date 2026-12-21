# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.27.0/ih-mcp-macos-universal.tar.gz"
  sha256 "cf7ab6701f8483b66538664bc63a9850fddbfc09f4ec1419c338199a29e19b4c"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.27.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "d2cc4a4b2510513e0f73992be7071ef5657f482145bd22b0d62a5080590bdcbf"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.27.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "4bbe3c573d42a1dfed5af48baf154f15cd21ab917c048c722c18860edc60bf64"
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
