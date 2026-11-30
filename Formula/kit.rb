class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.68.0/kit_v0.68.0_darwin_arm64.tar.gz"
      sha256 "439dd5f34fae33fda39e3ee1cc46166eb35e7942a9fe598ea8215d7271e53d63"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.68.0/kit_v0.68.0_darwin_amd64.tar.gz"
      sha256 "d39ad686a61103dcaa29af673966ed58a46eb9fd1a214c06c355117c4ab6d7fa"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.68.0/kit_v0.68.0_linux_arm64.tar.gz"
      sha256 "926936aa4a30867e95e373d6d3b084b5c655f53cb5dbc8f74c9c5209c617133f"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.68.0/kit_v0.68.0_linux_amd64.tar.gz"
      sha256 "a60aef581d1e17041fa920d57bbef5689ba901c2058b502369cd656c804a6abd"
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
    assert_match "kit 0.68.0 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
