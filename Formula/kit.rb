class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.74.0/kit_v0.74.0_darwin_arm64.tar.gz"
      sha256 "fe89c66d9083914d8a0329db22de10c6dc8b3dc31500ecf99b16f4ee73aea4b6"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.74.0/kit_v0.74.0_darwin_amd64.tar.gz"
      sha256 "6a3422d4cfd04c458b268d4d70fc4c6d334a6b328a59e3ffda16d26d4ba06eac"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.74.0/kit_v0.74.0_linux_arm64.tar.gz"
      sha256 "3a9db296862d1f1e8440a09b50e66ec8f8e83bb2503839a6e0b385112998430d"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.74.0/kit_v0.74.0_linux_amd64.tar.gz"
      sha256 "c2b0a9ce8b676901e6c8b2c48147d524d2ff0fe43a89ed3dd584b234a5fae3cb"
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
    assert_match "kit 0.74.0 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
