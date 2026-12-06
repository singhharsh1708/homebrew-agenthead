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
    system "npm", "install", *std_npm_args
    resource("mcp").stage do
      system "npm", "install", *std_npm_args(prefix: libexec/"mcp")
    end
    bin.install_symlink Dir["#{libexec}/bin/*"]
    bin.install_symlink libexec/"mcp/bin/agenthead-mcp"
  end

  test do
    assert_match "agenthead", shell_output("#{bin}/agenthead --help")
    assert_match "0.2.0", shell_output("#{bin}/agenthead --version")
  end
end
