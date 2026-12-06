class CodepulseCli < Formula
  desc "Closed-loop AI code review, 36-language AST blast-radius, SAST, and 18-tool MCP CLI"
  homepage "https://github.com/codepulse-oss/CodePulse"
  url "https://registry.npmjs.org/@codepulse-oss/cli/-/cli-3.2.7.tgz"
  sha256 "f257d5dfdaa4273cf4628e73a8437e3b097c091b863fb6f4d34bdedd4347a57f"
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
