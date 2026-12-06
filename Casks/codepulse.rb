cask "codepulse" do
  arch arm: "arm64", intel: "x64"

  version "3.2.4"
  sha256 arm: "561294bcebfe34b5e25a10bd922f4f210d901b6eb5a93c877c2754bce7b23293",
         intel: "26ae4c34bf2b79153a9951d8389847254dc65941dafa4524e7ba77e078672af4"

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