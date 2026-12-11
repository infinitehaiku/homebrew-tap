# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.17.1/ih-mcp-macos-universal.tar.gz"
  sha256 "27ff23d5eab63cf321744e57d7c326ea48c6d9b56ca4139be0d96f2360063ac2"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.17.1/ih-mcp-linux-x86_64.tar.gz"
      sha256 "606eb49603f64a42c5acfbc43ed7c30eaa481afed5d9ada68992ce04e897b7d0"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.17.1/ih-mcp-linux-arm64.tar.gz"
      sha256 "59690f92af552afddc511a79af347f61d931fbb689b457c50c354c811a7cda6d"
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
