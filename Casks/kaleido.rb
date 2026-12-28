cask "kaleido" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "5c834575051320e499fe0b6298399e8171029b14a752a9aa0086ad8ec042be6a",
         intel: "5a1f517ddc7b23605391ae945189c29cd24bab58ef08618a9275dbdb0a938cd2"

  url "https://github.com/Hey-Kaleido/kaleido/releases/download/v#{version}/Kaleido-macos-#{arch}.dmg",
      verified: "github.com/Hey-Kaleido/kaleido/"
  name "Kaleido"
  desc "Free, open-source AI assistant at the top of your screen"
  homepage "https://heykaleido.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  app "Kaleido.app"

  zap trash: [
    "~/Library/Application Support/com.heykaleido.mac",
    "~/Library/Caches/com.heykaleido.mac",
    "~/Library/Preferences/com.heykaleido.mac.plist",
  ]

  caveats <<~EOS
    Kaleido is signed with its own certificate and is not notarized by Apple yet.
    If macOS blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/Kaleido.app
    or open System Settings > Privacy & Security and click Open Anyway.
  EOS
end
