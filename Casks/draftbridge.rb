cask "draftbridge" do
  arch arm: "arm64", intel: "x64"

  version "0.17.1"
  sha256 arm:   "548cdef0450f4ce261b59290bc657c230bb66bd35fde12aaed6725db31227cdc",
         intel: "76e082b7817af2fa4f289f783c6204300c6dfbea789f9de8e0548e5411abb27e"

  url "https://updates.writerslogic.com/draftbridge/Draftbridge-#{version}-#{arch}.dmg"
  name "Draftbridge for Scrivener"
  name "Draftbridge"
  desc "Connects Scrivener projects to AI apps"
  homepage "https://writerslogic.com/draftbridge"

  livecheck do
    url "https://updates.writerslogic.com/draftbridge/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Draftbridge.app"

  uninstall quit: "com.writerslogic.draftbridge"

  # ~/.scrivener-mcp is left alone: the free scrivener-mcp server keeps the writer's data there.
  zap trash: [
    "~/Library/Application Support/Draftbridge",
    "~/Library/Caches/com.writerslogic.draftbridge",
    "~/Library/HTTPStorages/com.writerslogic.draftbridge",
    "~/Library/Preferences/com.writerslogic.draftbridge.plist",
    "~/Library/Saved Application State/com.writerslogic.draftbridge.savedState",
  ]

  caveats <<~EOS
    Connecting AI apps needs a Draftbridge license ($9.99, one time, up to 3 computers):
      https://writerslogic.com/draftbridge

    Before uninstalling, use Draftbridge's Settings to remove it from your AI apps.
  EOS
end
