cask "internswarm" do
  version "0.1.4"
  sha256 "d57b9cfaa423d1d065c7837c6da4b94d025d69cdf2eb27755af908bcd7b22ff4"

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
