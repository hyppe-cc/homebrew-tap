cask "strays" do
  version "2.1.0"
  sha256 "73c67c21c778632b87e4d72b2499ded7bb60eedef7cc2ab677287a8df30ae4df"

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
