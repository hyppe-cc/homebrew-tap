cask "strays" do
  version "2.0.1"
  sha256 "34a527280af3b3ae5a1f15491f96754a014a0588ad77c5b34845e7b846c9c4cf"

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
