cask "mdmac" do
  # Updated by the Release workflow in rempairamore/MDMAc (the first release replaces the placeholder sha256)
  version "1.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/rempairamore/MDMAc/releases/download/v#{version}/MDMAc_v#{version}.dmg"
  name "MDMAc"
  desc "Markdown viewer with Quick Look previews"
  homepage "https://github.com/rempairamore/MDMAc"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MDMAc.app"

  uninstall quit: "app.mdmac.MDMAc"

  zap trash: [
    "~/Library/Caches/app.mdmac.MDMAc",
    "~/Library/Containers/app.mdmac.MDMAc.QuickLook",
    "~/Library/Preferences/app.mdmac.MDMAc.plist",
    "~/Library/Saved Application State/app.mdmac.MDMAc.savedState",
    "~/Library/WebKit/app.mdmac.MDMAc",
  ]

  caveats <<~EOS
    MDMAc is not notarized by Apple. On first launch macOS blocks it:
    open System Settings > Privacy & Security and click "Open Anyway".

    Open MDMAc once to turn on the Quick Look (space bar) preview.
    To open .md files with MDMAc by default, use MDMAc Settings > Make MDMAc the default.
  EOS
end
