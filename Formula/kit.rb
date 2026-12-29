class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.80.3/kit_v0.80.3_darwin_arm64.tar.gz"
      sha256 "5429448ba4336245e100d14fbfe8b8e0cbc7a36bee9ad9aecf9f28928a913ba0"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.80.3/kit_v0.80.3_darwin_amd64.tar.gz"
      sha256 "fd7a17e4112a4449b4e80413757ab1530b84c1d53f989cfc1a026165dd7eef31"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.80.3/kit_v0.80.3_linux_arm64.tar.gz"
      sha256 "cbeeca61bee8c72d8e8614bae1faa10562f07ae7e9f96a3be2aa858f8cf518d6"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.80.3/kit_v0.80.3_linux_amd64.tar.gz"
      sha256 "3be032e84cd2750958aa3037469799805a24c89d8cbc02cb49792d15514230d5"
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
    assert_match "kit 0.80.3 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
