cask "varco" do
  arch arm: "arm64", intel: "x86_64"

  version "0.9.0"
  sha256 arm:   "1ebf21c67e3d54b8f84a1178d613080a3ecebdc88e99b8aa4c4119385a0c8e75",
         intel: "9a8ee36044bafd0a14950ac628b7c12ecaa39d0d22cbee772ca1cd0e6b559143"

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
