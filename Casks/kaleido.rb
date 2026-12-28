cask "kaleido" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.3"
  sha256 arm:   "56bacdc1c6f136bb32016fd530c5b398aadf465f12ea5252f361083640e3f14e",
         intel: "32c9042a5d91a6af53dd6c24602d5ff34a9f91c2af3fcfc3ce7ff7525242c7d4"

  url "https://github.com/Hey-Kaleido/kaleido/releases/download/v#{version}/Kaleido-macos-#{arch}.dmg"
  name "Kaleido"
  desc "Free, open-source AI assistant at the top of your screen"
  homepage "https://heykaleido.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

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
