class CodepulseCli < Formula
  desc "Closed-loop AI code review, 36-language AST blast-radius, SAST, and 18-tool MCP CLI"
  homepage "https://github.com/codepulse-oss/CodePulse"
  url "https://registry.npmjs.org/@codepulse-oss/cli/-/cli-3.2.2.tgz"
  sha256 "0598e5e0dd47ac5126702043a07a66c1c68930d5ae09dac0bd91b5bc6b4dac71"
  license "AGPL-3.0-only"

  depends_on "node@22"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "codepulse", shell_output("#{bin}/codepulse --help")
  end
end
