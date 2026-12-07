class CodepulseCli < Formula
  desc "Closed-loop AI code review, 36-language AST blast-radius, SAST, and 44-tool MCP CLI"
  homepage "https://github.com/codepulse-oss/CodePulse"
  url "https://registry.npmjs.org/@codepulse-oss/cli/-/cli-3.3.0.tgz"
  sha256 "7dc944176bdf97f81c151bf54cd2196f0b2230204128e8e095eead8a0a013f39"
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
