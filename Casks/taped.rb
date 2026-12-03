# Homebrew cask template for Taped. Lives in a (public) tap, e.g. drahosistvan/homebrew-tap as
# Casks/taped.rb; the release workflow bumps version + sha256 per arch on every tag.
# Downloads come from tapedapp.com because the source repository is private.
#
#   brew tap drahosistvan/tap
#   brew install --cask taped
cask "taped" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.1"
  sha256 arm:   "7ed0efb5236815e9be99c0890eb8cfb6648b6c58361a5e1697e6ee34c485d817",
         intel: "a3a014e78650c589f9f4769791d670faa55a9259d63a53165c080f3c746b9f54"

  url "https://tapedapp.com/downloads/Taped-#{version}-#{arch}.dmg"
  name "Taped"
  desc "Menubar video archiver (yt-dlp inside)"
  homepage "https://tapedapp.com/"

  livecheck do
    url "https://tapedapp.com/appcast-#{arch}.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Taped.app"
  # The `taped` command line (docs/integration-api.md).
  binary "#{appdir}/Taped.app/Contents/Helpers/taped"

  zap trash: [
    "~/Library/Application Support/Taped",
    "~/Library/Caches/com.tapedapp.app",
    # Bundle id before 1.x was dev.taped.app; an older install leaves these behind.
    "~/Library/Caches/dev.taped.app",
    "~/Library/Preferences/com.tapedapp.app.plist",
    "~/Library/Preferences/dev.taped.app.plist",
  ]
end
