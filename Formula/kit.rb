class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.75.0/kit_v0.75.0_darwin_arm64.tar.gz"
      sha256 "e28d9063d0573e329f3fb8785449588e2cee7cd93f2b8542999c372627052659"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.75.0/kit_v0.75.0_darwin_amd64.tar.gz"
      sha256 "0ce84e24954c0bc7ce93d4cd6e4dfb74717b472491ac0e95b1be44508f2ead0f"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.75.0/kit_v0.75.0_linux_arm64.tar.gz"
      sha256 "fe3b5e6757fc31e5b68717daf623a1ad2ca58a1209ff9b90f18e42b91f8f9546"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.75.0/kit_v0.75.0_linux_amd64.tar.gz"
      sha256 "4347c9a2a12e268674c49aceb54cec365b0a8a208ff6d3e6e7271faec15e6d7a"
    end
  end

  def install
    bin.install "kit"
  end

  def caveats
    return if !OS.mac? || !Hardware::CPU.arm?

    <<~EOS
      On Apple Silicon Macs, Kit for Mac includes kit and Kit Server and keeps
      them up to date:
        brew install --cask akonwi/tap/kit-app
      Its Set up Kit checklist replaces this formula, asking before each change.
    EOS
  end

  test do
    assert_match "kit 0.75.0 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
