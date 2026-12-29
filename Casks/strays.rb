cask "strays" do
  version "2.2.0"
  sha256 "5a4093b72f65c0e6767e81f7a282fdc22601438639f1217b13a1245b5e08943b"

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
