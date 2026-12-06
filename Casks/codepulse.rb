cask "codepulse" do
  arch arm: "arm64", intel: "x64"

  version "3.2.7"
  sha256 arm: "946bb11c99a1148f2efe044c827c6c96ee5d0df8640f11cd8d48033ed18029c5",
         intel: "5f70b122533c61011d0323bb95952cca5b2c610aa91221d038435b8e372aad6e"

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
