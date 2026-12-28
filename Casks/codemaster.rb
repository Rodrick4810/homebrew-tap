cask "codemaster" do
  version "1.8.20"
  sha256 "e97cf24d8d23aaa94a2d946e3c0cb7a19efd28bfabeb50018963c5d73a73fa89"

  url "https://github.com/Rodrick4810/codemaster-releases/releases/download/v#{version}/Codemaster-#{version}.dmg"
  name "Codemaster"
  desc "Editor for SQL and Python with vim keys, database consoles and coding agents"
  homepage "https://github.com/Rodrick4810/codemaster-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Codemaster.app"

  zap trash: [
    "~/.config/codemaster",
    "~/Library/Caches/Codemaster",
    "~/Library/Preferences/dev.codemaster.Codemaster.plist",
    "~/Library/Saved Application State/dev.codemaster.Codemaster.savedState",
  ]

  caveats <<~EOS
    Codemaster is signed with its author's own certificate, not an Apple Developer ID,
    and isn't notarized, so macOS blocks its first launch. Open it once, then choose
    Open Anyway in System Settings > Privacy & Security. Updates keep that approval.
  EOS
end
