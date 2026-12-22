# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.28.0/ih-mcp-macos-universal.tar.gz"
  sha256 "877e55ab59252811f0d8f1e38b3879fa744c5fa3bb8a93c4b93c1648b20be3f9"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.28.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "501a4ddd596e5f7a8b0dfa4b231c6c01c3dda30206239761e024230d50e23b72"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.28.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "0fe6e3ddef1d883f6d6ff45cbf821ce896a1967a642d7d6956dd7cf461273781"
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
