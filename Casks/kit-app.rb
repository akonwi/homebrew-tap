cask "kit-app" do
  version "0.24.0"
  sha256 "e899ddbb0cd636de213612dfef185eacf07dfc18e3d9b5e4eb88ee9d4c9b51a7"

  url "https://github.com/akonwi/kit/releases/download/macos-v#{version}/kit_macos-v#{version}_darwin_arm64.zip"
  name "Kit"
  desc "Native desktop client for the Kit coding agent"
  homepage "https://github.com/akonwi/kit"

  livecheck do
    url :url
    regex(/^macos-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Kit.app"
  binary "#{appdir}/Kit.app/Contents/Helpers/Server.kit/Contents/MacOS/kit"

  caveats <<~EOS
    Kit for Mac includes kit and Kit Server and updates them with itself. On
    first launch, Set up Kit offers to move this Mac's server and kit command
    over from Homebrew's kit formula, asking before each change.

    Uninstalling, reinstalling, or upgrading this cask leaves Kit Server
    running and ~/.kit/server in place; Kit for Mac uses or replaces them when
    it launches. To remove them too, run `kit server stop` before
    uninstalling, then delete ~/.kit/server. Sessions and settings in ~/.kit
    stay. A ~/.local/bin/kit link that Set up Kit made leads nowhere once
    ~/.kit/server is gone, until Kit for Mac runs again.
  EOS
end
