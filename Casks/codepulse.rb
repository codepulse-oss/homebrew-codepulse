cask "codepulse" do
  arch arm: "arm64", intel: "x64"

  version "3.2.2"
  sha256 arm: "0304cd699691497d37d1663c30863d7e4c5c97b83b345fa39024e6222b19aba2",
         intel: "4faec91510fab68b9a529ae02393d2a78fdadfa0bc110f465867536fa2a35a81"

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
