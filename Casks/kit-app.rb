cask "kit-app" do
  version "0.25.1"
  sha256 "7e1c69596766b208f9e0c53cb0829e0d018ef2111b48dcbb2367b26f1e73b55d"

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

  # Only ~/.kit/server, which Kit for Mac installs; the rest of ~/.kit is
  # shared with the kit formula.
  zap trash: "~/.kit/server"

  caveats <<~EOS
    Kit for Mac includes kit and Kit Server and updates them with itself. On
    first launch, Set up Kit offers to move this Mac's server and kit command
    over from Homebrew's kit formula, asking before each change.

    Uninstalling this cask leaves Kit Server running from ~/.kit/server, and a
    ~/.local/bin/kit link Set up Kit made keeps working. To remove them too,
    run `kit server stop`, then `brew uninstall --zap --cask kit-app`, and
    remove ~/.local/bin/kit. Sessions and settings in ~/.kit stay.
  EOS
end
