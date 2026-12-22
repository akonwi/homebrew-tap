class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.78.0/kit_v0.78.0_darwin_arm64.tar.gz"
      sha256 "296da5325a8303949730ec2da32992f0ff8e877a7dbc8296ea5a1c1f0f5975af"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.78.0/kit_v0.78.0_darwin_amd64.tar.gz"
      sha256 "b90cad99cb2552389147897bb1b8c6ced2ad1ea2c8ff0c2553b1f08138bee6be"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.78.0/kit_v0.78.0_linux_arm64.tar.gz"
      sha256 "9f13db14302b9afe73c4cb086707a03772daf381b6aaec22860ba51631249343"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.78.0/kit_v0.78.0_linux_amd64.tar.gz"
      sha256 "b2d9d00f4a6f6051ccb6d2d5e1dc6c9fcc49507c3d8aba1f957a4095d51aae3b"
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
    assert_match "kit 0.78.0 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
