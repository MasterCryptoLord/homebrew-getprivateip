cask "getprivateip" do
  # The app updates itself, and the download is always the newest release,
  # so this file never needs a version bump.
  version :latest
  sha256 :no_check

  url "https://getprivateip.com/download/mac"
  name "GetPrivateIP"
  desc "Dedicated IP VPN client"
  homepage "https://getprivateip.com/"

  auto_updates true
  depends_on macos: :monterey

  app "GetPrivateIP.app"

  # Disconnect first (the helper's "down"), so DNS and routes go back to
  # normal, then remove the helper and its files.
  uninstall quit:   "com.getprivateip.app",
            script: {
              executable:   "/Library/PrivilegedHelperTools/com.getprivateip.helper",
              args:         ["down"],
              sudo:         true,
              must_succeed: false,
            },
            delete: [
              "/Library/PrivilegedHelperTools/com.getprivateip.helper",
              "/Library/Application Support/GetPrivateIP",
              "/etc/sudoers.d/getprivateip",
            ]

  zap trash: [
    "~/Library/Application Support/com.getprivateip.app",
    "~/Library/Caches/com.getprivateip.app",
    "~/Library/HTTPStorages/com.getprivateip.app*",
    "~/Library/Preferences/com.getprivateip.app.plist",
    "~/Library/Saved Application State/com.getprivateip.app.savedState",
    "~/Library/WebKit/com.getprivateip.app",
  ]

  caveats <<~EOS
    GetPrivateIP isn't notarised by Apple yet. If macOS says it can't verify
    the app the first time, open System Settings > Privacy & Security and
    click Open Anyway.
  EOS
end
