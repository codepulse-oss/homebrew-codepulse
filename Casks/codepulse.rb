cask "codepulse" do
  arch arm: "arm64", intel: "x64"

  version "3.2.3"
  sha256 arm: "3321b08be11992b3a2216980ffcbc3cfb974ef241d8b63a14adc1e32d9222ccf",
         intel: "c6907f65a1a1f3c0fe5e723ffd0f14d43984bb19aaee8f43cd6f9124195bd26d"

  url "https://github.com/codepulse-oss/CodePulse/releases/download/v#{version}/CodePulse-#{version}-#{arch}.dmg",
      verified: "github.com/codepulse-oss/CodePulse/"
  name "CodePulse"
  desc "Local-first AI Code Intelligence, AST Security, Reachability & Verification Cockpit"
  homepage "https://github.com/codepulse-oss/CodePulse"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "CodePulse.app"

  zap trash: [
    "~/Library/Application Support/CodePulse",
    "~/Library/Preferences/dev.codepulse.desktop.plist",
    "~/.codepulse",
  ]
end