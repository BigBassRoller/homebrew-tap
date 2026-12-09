cask "bigbassroller-studio" do
  version "0.1.0"
  sha256 "bb3468a995265f644fbd550e5727dfbc529cb394df3103152a30e7817838cea3"

  url "https://github.com/BigBassRoller/bbr/releases/download/v0.1.0/bigbassroller-studio-#{version}-mac-arm64.dmg"
  name "Bigbassroller Studio"
  desc "Desktop editor for Bigbassroller apps"
  homepage "https://bigbassroller.com"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Bigbassroller Studio.app"

  caveats <<~EOS
    This test build is not notarized by Apple. The first time you open it, macOS blocks it:
    open System Settings > Privacy & Security and click Open Anyway.
  EOS
end
