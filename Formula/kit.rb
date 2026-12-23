class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.79.0/kit_v0.79.0_darwin_arm64.tar.gz"
      sha256 "2a40179bd8a95a7422ee4b0007d63f1549ff3dee1e1b1e18550d1deebda09674"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.79.0/kit_v0.79.0_darwin_amd64.tar.gz"
      sha256 "a9ec243f737237aa119f613efd6dd066be2e4be0d8d4cd85157d85772321c0f2"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.79.0/kit_v0.79.0_linux_arm64.tar.gz"
      sha256 "515d6223051f1b3cacc7d4d30d5e130e0b7a4e32e31c42ce9eeeb946b3357ef2"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.79.0/kit_v0.79.0_linux_amd64.tar.gz"
      sha256 "a2b2b177f13e1c8aed9e81bd0f96744b12a7c401059021492370968b1e67589c"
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
    assert_match "kit 0.79.0 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
