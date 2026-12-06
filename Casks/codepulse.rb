cask "codepulse" do
  arch arm: "arm64", intel: "x64"

  version "3.2.5"
  sha256 arm: "bf17bb89adfb9b2edf5594a0cd050c903c0d6ed2bc2d29b701c43400b043bd37",
         intel: "d033ae9145b06fbf35baa9af17a95525b1684a41396e60042ae4c5f983f253fa"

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
