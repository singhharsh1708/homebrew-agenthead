class Agenthead < Formula
  desc "Local context layer and conductor for coding agents"
  homepage "https://singhharsh1708.github.io/agenthead/"
  url "https://registry.npmjs.org/@agenthead/cli/-/cli-0.3.0.tgz"
  sha256 "198e3e379e89c3c823ba7725c496d865e24b513f3a32959b0a3003abc811fca5"
  license "Apache-2.0"

  depends_on "node"

  resource "mcp" do
    url "https://registry.npmjs.org/@agenthead/mcp/-/mcp-0.3.0.tgz"
    sha256 "3d44da0ffb72df26a614902846fe2e59963fa419037ddff0f16a42cbe628352d"
  end

  def install
    # Install the CLI tarball and the MCP resource with their published
    # @agenthead/* dependencies. std_npm_args pins --before to the tarball date,
    # which predates the same-day dependency releases, so set the flags here.
    npm_args = %W[--prefix=#{libexec} --no-audit --no-fund --omit=dev --cache=#{buildpath}/npm-cache]
    system "npm", "install", *npm_args, cached_download
    system "npm", "install", *npm_args, resource("mcp").cached_download
    bin.install_symlink libexec/"node_modules/.bin/agenthead"
    bin.install_symlink libexec/"node_modules/.bin/agenthead-mcp"
  end

  test do
    assert_match "agenthead", shell_output("#{bin}/agenthead --help")
    assert_match "0.3.0", shell_output("#{bin}/agenthead --version")
  end
end
