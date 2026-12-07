# Deprecated: foot for macOS has been renamed to Shoe (gobijan/shoe)
cask "foot" do
  version "1.28.0-macos.35"
  sha256 "956a6c8809da5eb8d7e11c919d2d81e1d893a9c3fe57cf5b417effa7bae49ce5"

  url "https://github.com/gobijan/shoe/releases/download/#{version}/foot-#{version}.zip"
  name "foot"
  desc "Renamed to Shoe — fast, native macOS persistent terminal & multiplexer"
  homepage "https://screenisland.com/shoe/"

  deprecate! date: "2026-12-07", because: "has been renamed to Shoe; run `brew uninstall --cask foot && brew install --cask gobijan/tap/shoe`"

  auto_updates true
  depends_on macos: :sonoma

  app "foot.app"
  binary "#{appdir}/foot.app/Contents/MacOS/foot"
  binary "#{appdir}/foot.app/Contents/MacOS/footclient"

  zap trash: [
    "~/Library/Caches/io.github.gobijan.foot",
    "~/Library/HTTPStorages/io.github.gobijan.foot",
    "~/Library/Preferences/io.github.gobijan.foot.plist",
    "~/Library/Saved Application State/io.github.gobijan.foot.savedState",
  ]

  caveats <<~EOS
    foot for macOS has been renamed to Shoe.
    To switch to Shoe (your existing foot.ini and SSH passwords are kept automatically):
      brew uninstall --cask foot
      brew install --cask gobijan/tap/shoe
  EOS
end
