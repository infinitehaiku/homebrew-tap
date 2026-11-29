# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.13.0/ih-mcp-macos-universal.tar.gz"
  sha256 "22f419d9bc7d8a34d9172b8852cfc68749f08720d3078b4a9f0a83c2a422a3e9"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.13.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "87e200400f71f2b5b65ced1dd44b408512ea6a37fe5378284ec7d7721233f553"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.13.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "e9fa6584ec46d3e40501dc00e0f45db6e0fa9c3c63a75f89e641500a05c57da9"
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
