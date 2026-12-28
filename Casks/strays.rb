cask "strays" do
  version "2.1.2"
  sha256 "b0d72ac9bc1557c84d9df6b704482f22fda17fea0680ded3019c7d965b747659"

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
