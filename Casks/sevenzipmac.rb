cask "sevenzipmac" do
  version "0.2.2"
  sha256 "0de075496d9ee2159151e3bf590c467a6b7973a702686b40394e6497067d7dda"

  url "https://github.com/SensArice/7z-MacOs/releases/download/v#{version}/SevenZipMac-#{version}-macos.dmg",
      verified: "github.com/SensArice/7z-MacOs/"
  name "7-Zip Mac"
  desc "Graphical front end for the 7-Zip archiver"
  homepage "https://github.com/SensArice/7z-MacOs"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "7-Zip Mac.app"

  caveats <<~EOS
    This build is signed ad-hoc, not with a Developer ID, so macOS Gatekeeper
    will refuse to launch it after installation. Approve it once with:

      xattr -dr com.apple.quarantine "#{appdir}/7-Zip Mac.app"

    or open it once from Finder with right-click → Open.
  EOS

  zap trash: [
    "~/Library/Preferences/com.renyansen.SevenZipMac.plist",
    "~/Library/Saved Application State/com.renyansen.SevenZipMac.savedState",
  ]
end
