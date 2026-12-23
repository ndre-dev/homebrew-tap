cask "unghost" do
  version "1.1.0"
  sha256 "ceaa4a2f1f2d501d27cd80682cff1d56d709807471ba4a06bce03542190e048a"

  url "https://github.com/ndre-dev/Unghost/releases/download/v#{version}/Unghost.zip"
  name "Unghost"
  desc "Menu bar app that clears extra Claude icons from the Dock"
  homepage "https://github.com/ndre-dev/Unghost"

  livecheck do
    url :url
    strategy :github_latest
  end

  deprecate! date: "2026-12-23", because: :discontinued

  depends_on macos: :ventura

  app "Unghost.app"

  # The app is not notarised yet. Clear the quarantine flag so it opens
  # without a Gatekeeper prompt. Remove this once releases are notarised.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Unghost.app"]
  end

  uninstall quit: "io.github.andrecamm.claudedockclean"

  zap trash: "~/Library/Preferences/io.github.andrecamm.claudedockclean.plist"

  caveats <<~EOS
    Unghost is retired and gets no more updates. If you installed the guard,
    remove it from your clone of the source repository:

      git pull
      python3 guard/patch.py --uninstall
  EOS
end
