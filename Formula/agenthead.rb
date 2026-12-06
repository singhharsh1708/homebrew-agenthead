class Agenthead < Formula
  desc "Local context layer and conductor for coding agents"
  homepage "https://singhharsh1708.github.io/agenthead/"
  url "https://registry.npmjs.org/@agenthead/cli/-/cli-0.2.0.tgz"
  sha256 "03f3fe6eb5930825b49d38946ef1011ae44f6030766c09d66d4981decc568631"
  license "Apache-2.0"

  depends_on "node"

  resource "mcp" do
    url "https://registry.npmjs.org/@agenthead/mcp/-/mcp-0.2.0.tgz"
    sha256 "428732c11df3b6491fc7363b20906ec58e911f9768b744703d71cabcb080ffa9"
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
    assert_match "0.2.0", shell_output("#{bin}/agenthead --version")
  end
end
