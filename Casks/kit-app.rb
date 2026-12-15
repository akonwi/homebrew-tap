cask "kit-app" do
  version "0.31.0"
  sha256 "e4fc491b2a20ab608a99c69cab2045114e3e2cf33e286031e92c955bc48b1778"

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
