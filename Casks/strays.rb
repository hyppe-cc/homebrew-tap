cask "strays" do
  version "2.1.1"
  sha256 "3d596c12b1ef05a1ad1695f7e714a86ac7229f3790b1e7a2a3206270ca6c9231"

  url "https://github.com/hyppe-cc/strays/releases/download/v#{version}/Strays-#{version}.zip"
  name "Strays"
  desc "Shows scattered files in one place"
  homepage "https://github.com/hyppe-cc/strays"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Strays.app"

  uninstall quit: "sh.hyppe.strays"

  zap trash: [
    "~/Library/Application Scripts/sh.hyppe.strays",
    "~/Library/Containers/sh.hyppe.strays",
  ]
end
