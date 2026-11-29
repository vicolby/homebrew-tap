cask "daddy-menu" do
  version "0.0.2"
  sha256 "a905c7bf234b294f69dd6736b632b3b8628b043f15acac34df0ff04bfc814457"

  url "https://github.com/vicolby/daddy-menu/releases/download/v#{version}/Daddy-Menu-#{version}-arm64.dmg"
  name "Daddy Menu"
  desc "Menu-bar app that builds its own widgets"
  homepage "https://github.com/vicolby/daddy-menu"

  depends_on arch: :arm64
  depends_on macos: :tahoe
  depends_on cask: "claude-code"

  app "Daddy Menu.app"
  uninstall quit: "com.github.vicolby.daddy-menu"

  caveats <<~EOS
    Daddy Menu asks the Claude Code CLI for widgets. Run `claude` once in a terminal and sign in before you ask for one.
  EOS

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Daddy Menu.app"],
                   must_succeed: false
  end
end
