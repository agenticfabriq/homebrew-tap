cask "internswarm" do
  version "0.1.3"
  sha256 "78c6b9e755665e53d739261332c96270b708b740dcaa45a798ee58c365e637bf"

  url "https://github.com/agenticfabriq/internswarm/releases/download/v#{version}/InternSwarm_#{version}_aarch64.dmg"
  name "InternSwarm"
  desc "Operator console for AI coding-agent sessions"
  homepage "https://github.com/agenticfabriq/internswarm"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "InternSwarm.app"

  zap trash: [
    "~/Library/Application Support/ai.internswarm.desktop",
    "~/Library/Caches/ai.internswarm.desktop",
    "~/Library/HTTPStorages/ai.internswarm.desktop",
    "~/Library/HTTPStorages/ai.internswarm.desktop.binarycookies",
    "~/Library/Preferences/ai.internswarm.desktop.plist",
    "~/Library/Saved Application State/ai.internswarm.desktop.savedState",
    "~/Library/WebKit/ai.internswarm.desktop",
  ]
end
