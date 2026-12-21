class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.77.0/kit_v0.77.0_darwin_arm64.tar.gz"
      sha256 "e10018d34569c0dfe4c66649b460a09d4b4bd3600a702aa6d9ed9efccba0967b"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.77.0/kit_v0.77.0_darwin_amd64.tar.gz"
      sha256 "6cbd285a2aa0098b3d40bcdcbb042806c6d2468dd4940f8f3708e1192b63110e"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.77.0/kit_v0.77.0_linux_arm64.tar.gz"
      sha256 "770062bd2376f9f2661e561c60acdadf16708c4f4746d1e089223aa6796b075b"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.77.0/kit_v0.77.0_linux_amd64.tar.gz"
      sha256 "e628f95e2323ab581dd36a8bd81bef1ad8d90f80230806df7543980c56304bab"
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
    assert_match "kit 0.77.0 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
