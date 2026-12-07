cask "codepulse" do
  arch arm: "arm64", intel: "x64"

  version "3.3.0"
  sha256 arm: "691e6f8d5bf103e55eaa1e1f340248e5887b66bedcf176e11defec7d2ead189e",
         intel: "21f59f6b6e5adc59570bb2cd1afd4d1b2e326a2d84deda86f909b3a57b34613b"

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
