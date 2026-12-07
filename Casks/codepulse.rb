cask "codepulse" do
  arch arm: "arm64", intel: "x64"

  version "3.3.1"
  sha256 arm:   "ea6b95c6ade9c5927463bb5e250d55406c00ad393f6caedaf8359fa547bc05d4",
         intel: "5bcda241fd298ddcb7347c853d2285fb346287857b63cfc7bfb2576757a72d56"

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
