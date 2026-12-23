# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.29.0/ih-mcp-macos-universal.tar.gz"
  sha256 "a3a6cd60077a002d96f57f8e9910356031cb08cb0349b44eeac4b8349cf5b1c5"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.29.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "4ebd2bb3bbaeb6a106d649b725e010fa41123e6722c1914fedaa3ad4840e3fd8"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.29.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "9ceb62baa18990c1feff7bf89705f660c3ffe29772e2dbad652d3854f4a70b21"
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
