class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.80.0/kit_v0.80.0_darwin_arm64.tar.gz"
      sha256 "7cf0734b88dfaf06cd730c31f70e3eda9ec5fdcaa919dc994ac993443fea6a9c"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.80.0/kit_v0.80.0_darwin_amd64.tar.gz"
      sha256 "bbd9b62aab0fa2d9d251713e40fff4432f0f813f7f30f13aa3560bfc1e700e3c"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.80.0/kit_v0.80.0_linux_arm64.tar.gz"
      sha256 "2c078828749a65c678545ac8480ccc71d3576204b092098d12a7a9020d87f085"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.80.0/kit_v0.80.0_linux_amd64.tar.gz"
      sha256 "ffc06089ba0c3e959d51689d528871ecde6d07a6e6995a5783e009c2293b6ed4"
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
    assert_match "kit 0.80.0 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
