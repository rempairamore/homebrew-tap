cask "varco" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.0"
  sha256 arm:   "86260bff52bbd78e1274ccda38df2c2a6a4bdbbdaa792cf1787e683d04a81c9c",
         intel: "5626fa3ac6726e6fff97d8e5b398e618a624a073dbad97941062870d47b6a2c1"

  url "https://github.com/rempairamore/VARCO/releases/download/v#{version}/VARCO-#{version}-#{arch}.pkg"
  name "VARCO"
  desc "Menu bar app for WireGuard, OpenVPN and port knocking"
  homepage "https://github.com/rempairamore/VARCO"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The package holds its own copy of OpenVPN and WireGuard; only knock comes from Homebrew
  depends_on formula: "knock"
  depends_on macos: :sequoia

  pkg "VARCO-#{version}-#{arch}.pkg"

  # The same as Uninstall.command; Homebrew also runs it when upgrading
  uninstall launchctl: "local.varcovpn.tunnelservice",
            quit:      "local.varcovpn.client",
            pkgutil:   "local.varcovpn.package",
            delete:    [
              "/Applications/VARCO.app",
              "/Library/LaunchDaemons/local.varcovpn.tunnelservice.plist",
              "/Library/Logs/VARCO",
              "/Library/PrivilegedHelperTools/local.varcovpn.runtime",
              "/private/var/run/varco-dns-lock",
            ]

  # One Keychain item per profile with a saved VPN login
  zap script: {
        executable: "/bin/sh",
        args:       [
          "-c",
          "i=0; while [ $i -lt 200 ] && /usr/bin/security delete-generic-password " \
          "-s local.varcovpn.client.openvpn >/dev/null 2>&1; do i=$((i + 1)); done",
        ],
      },
      trash:  [
        "~/Library/Application Support/VarcoVPN",
        "~/Library/Preferences/local.varcovpn.client.plist",
      ]

  caveats <<~EOS
    VARCO connects through a background service. If macOS asks, allow VARCO
    under System Settings > General > Login Items, then open it from Applications.

    Upgrading or uninstalling quits VARCO and disconnects the VPN.
    To also remove your profiles, preferences and saved VPN logins:
      brew uninstall --zap --cask rempairamore/tap/varco
  EOS
end
