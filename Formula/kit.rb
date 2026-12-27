class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.80.2/kit_v0.80.2_darwin_arm64.tar.gz"
      sha256 "05eb010e481c1f40f77d60a95c8235fd9aaac9859b5065fda80ac1246e3b4632"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.80.2/kit_v0.80.2_darwin_amd64.tar.gz"
      sha256 "bb129512c61a9e0aefc8cd57a0a3570a47fa69d091e39a7f019fb05b8b75ff44"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.80.2/kit_v0.80.2_linux_arm64.tar.gz"
      sha256 "9e6e99ed57dbfe70a5b50328d5427a243f4c521da835c4ec2c35f694a6786ff3"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.80.2/kit_v0.80.2_linux_amd64.tar.gz"
      sha256 "e6b35061a9aa1151d4bfa7369be7d8057d82683f8afb9a0b3a87c8a692bb26d0"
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
    assert_match "kit 0.80.2 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
