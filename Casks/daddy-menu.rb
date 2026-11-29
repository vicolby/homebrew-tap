cask "daddy-menu" do
  version "0.0.1"
  sha256 "262e725929e9d146798aaada9056ef6c33f27db874af9e560059ed844f596c6d"

  url "https://github.com/vicolby/daddy-menu/releases/download/v#{version}/Daddy-Menu-#{version}-arm64.dmg"
  name "Daddy Menu"
  desc "Menu-bar app that builds its own widgets"
  homepage "https://github.com/vicolby/daddy-menu"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Daddy Menu.app"
  uninstall quit: "com.github.vicolby.daddy-menu"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Daddy Menu.app"],
                   must_succeed: false
  end
end
