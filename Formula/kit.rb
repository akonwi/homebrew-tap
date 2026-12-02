class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.69.1/kit_v0.69.1_darwin_arm64.tar.gz"
      sha256 "4d580d1d00d842873423ab121d3e31fa854f01f5bd2e240aed10e9ff8b32b798"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.69.1/kit_v0.69.1_darwin_amd64.tar.gz"
      sha256 "fbe2385da3e574a8dfbaf4085528d6e4ebd473b0e9ad1c68ed8b2def58f9bbf3"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.69.1/kit_v0.69.1_linux_arm64.tar.gz"
      sha256 "01a8c76f6f9b1a2e029f07240bee996b66957252d69d4f19c1e63e13fdd3ade7"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.69.1/kit_v0.69.1_linux_amd64.tar.gz"
      sha256 "11b44361d697818435cdb8f679c9189b2c56f520978fff8fb570c6d251f19c1b"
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
    assert_match "kit 0.69.1 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
