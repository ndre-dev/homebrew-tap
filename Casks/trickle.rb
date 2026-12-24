cask "trickle" do
  version "1.4.0"
  sha256 "d67ac71e7870ad46ebca248b5764580194061a11b0468246592166ccb06c58f3"

  url "https://github.com/ndre-dev/Trickle/releases/download/v#{version}/Trickle.zip"
  name "Trickle"
  desc "Menu bar app that shows live charging wattage"
  homepage "https://ndre.dev/trickle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Trickle.app"

  # The app is not notarised yet. Clear the quarantine flag so it opens
  # without a Gatekeeper prompt. Remove this once releases are notarised.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Trickle.app"]
  end

  uninstall quit: "io.github.andrecamm.chargewatts"

  zap trash: "~/Library/Preferences/io.github.andrecamm.chargewatts.plist"
end
