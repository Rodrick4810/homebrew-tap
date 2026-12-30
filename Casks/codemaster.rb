cask "codemaster" do
  version "2.4.2"
  sha256 "392c7f6c0cacf389f9009d1a701ffb7488be0ebc868ce9937d67d3a8e1ece67b"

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
