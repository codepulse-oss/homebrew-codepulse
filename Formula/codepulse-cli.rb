class CodepulseCli < Formula
  desc "Closed-loop AI code review, 36-language AST blast-radius, SAST, and 18-tool MCP CLI"
  homepage "https://github.com/codepulse-oss/CodePulse"
  url "https://registry.npmjs.org/@codepulse-oss/cli/-/cli-3.2.3.tgz"
  sha256 "6c1a1c9ed402205bd532c7afec4ebdce2ac25ac3d26bc7c2b30ec7e79e1ddbb4"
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