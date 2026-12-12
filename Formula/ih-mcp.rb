# Rendered by ih-infra scripts/brew_formula.py from config/ih-mcp-release.json; do not edit.
class IhMcp < Formula
  desc "Read-only MCP server for Infinite Haiku observability"
  homepage "https://infinitehaiku.com/docs/connect-ai-agent"
  # macOS (one universal archive); Linux overrides it per CPU below.
  url "https://infinitehaiku.com/download/ih-mcp/0.19.0/ih-mcp-macos-universal.tar.gz"
  sha256 "fabfd5cb78bf0ee126a19dd2c92376fde7b4cd445f9d096399d999da7472fad6"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://infinitehaiku.com/download/ih-mcp/0.19.0/ih-mcp-linux-x86_64.tar.gz"
      sha256 "d033bb48ecccaf1106c795aff5dfdcf6a7f463a1fdd94936dca490d9135fda2a"
    end
    on_arm do
      url "https://infinitehaiku.com/download/ih-mcp/0.19.0/ih-mcp-linux-arm64.tar.gz"
      sha256 "bfb9dcbb2363c7884963c85cad3848402d40c951c06f77f7e108f6c05ca605bd"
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
