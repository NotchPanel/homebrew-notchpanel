cask "notchpanel" do
  version "1.2.0"
  sha256 "407a0ae3e5983dc9908ab0bd37ebf3886ee030026c6dd2421883edfebb75fe0a"

  url "https://notchpanel.com/NotchPanel.dmg"
  name "NotchPanel"
  desc "Share, mixer, clipboard, and Companion from the Mac notch"
  homepage "https://notchpanel.com/"

  livecheck do
    url "https://notchpanel.com/checkout.json"
    strategy :json do |json|
      json["appVersion"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "NotchPanel.app"

  # Ad-hoc signature plus quarantine is reported as malware / damaged.
  # Strip quarantine so free Homebrew installs open cleanly.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/NotchPanel.app"], must_succeed: false
  end

  uninstall quit: "app.notchpanel.NotchPanel"

  zap trash: [
    "~/Library/Preferences/app.notchpanel.NotchPanel.plist",
    "~/Library/Application Support/NotchPanel",
  ]

  caveats do
    <<~EOS
      NotchPanel is a Mac app (not a shell command). Open it with:

        open -a NotchPanel

      Or launch NotchPanel from Applications / Spotlight.

      Free install: 30-day mixer trial and 10 MB worldwide Share.
      Buy a license at notchpanel.com, then paste the Polar key in the app
      under Help → Activation for 2 GB Share and the full mixer.
    EOS
  end
end
