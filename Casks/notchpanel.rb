cask "notchpanel" do
  version "1.4.1"
  sha256 "e5cb3546c53022099f3ed725e4a339a1a45235a80ab6f83980d00110b9953705"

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
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/NotchPanel.app"], must_succeed: false
  end

  # Launch outside the sandboxed install-steps runner (open needs LaunchServices).
  postflight do
    sleep 1
    system_command "/usr/bin/open",
                   args: ["#{appdir}/NotchPanel.app"],
                   must_succeed: false
  end

  uninstall quit: "app.notchpanel.NotchPanel"

  zap trash: [
    "~/Library/Preferences/app.notchpanel.NotchPanel.plist",
    "~/Library/Application Support/NotchPanel",
  ]

  caveats do
    <<~EOS
      NotchPanel launches after install. Later, open it from Applications
      or with: open -a NotchPanel

      Free install: 30-day mixer trial and 10 MB worldwide Share.
      Buy a license at notchpanel.com, then paste the Polar key in the app
      under Help → Activation for 2 GB Share and the full mixer.
    EOS
  end
end
