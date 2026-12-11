class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.73.0/kit_v0.73.0_darwin_arm64.tar.gz"
      sha256 "94a438e4b300c0c4e84da8fcbee415e709c8a5f14077573139556b1b9dc126ec"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.73.0/kit_v0.73.0_darwin_amd64.tar.gz"
      sha256 "32ac789fdc9fe6b7060676534c88f4d2a502b94cc249f0e304f38b27fb8b2886"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.73.0/kit_v0.73.0_linux_arm64.tar.gz"
      sha256 "e9cd7830e769c93681f1df06c9c3f2c97f47f557883a409b77997bb252f61f6f"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.73.0/kit_v0.73.0_linux_amd64.tar.gz"
      sha256 "163ce10c2ab1316cfb0b5713aa35fccc2fefe9667aae36a0a688c599879099c7"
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
    assert_match "kit 0.73.0 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
