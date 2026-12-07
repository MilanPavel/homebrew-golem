# Made by golem's release workflow from packaging/homebrew/golem-app.rb.in in
# https://github.com/MilanPavel/golem. Change it there: the next release replaces
# this file.
cask "golem-app" do
  version "0.27.1"
  sha256 "dace4f703af22502fcc2df1996ca21cd314e7520a3772743956492ad15f84048"

  url "https://github.com/MilanPavel/golem/releases/download/v#{version}/Golem-#{version}-darwin-arm64.dmg"
  name "Golem"
  desc "Personal AI agent that runs on your own machine"
  homepage "https://github.com/MilanPavel/golem"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  # The app updates itself (Tauri updater, signed feed), so brew upgrade leaves it alone.
  auto_updates true

  app "Golem.app"

  uninstall quit: "dev.heygolem.desktop"

  # Chats and settings are in ~/.golem; zap leaves them.
  zap trash: [
    "~/Library/Application Support/dev.heygolem.desktop",
    "~/Library/Caches/dev.heygolem.desktop",
    "~/Library/WebKit/dev.heygolem.desktop",
  ]

  # No service block: the app and golem daemon install own the launchd job, the same
  # way for every install. Two owners would start two daemons.
  caveats <<~EOS
    Install this app or the golem formula, not both: they share one service,
    the launchd job dev.golem.daemon, and the one that installed it last is the
    one it runs. Closing the window keeps golem running in the menu bar.
    Chats and settings stay in ~/.golem after you remove the app.
  EOS
end
