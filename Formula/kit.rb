class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.76.0/kit_v0.76.0_darwin_arm64.tar.gz"
      sha256 "a600ead69e3e137117b6268415770438f0d8406218cae96c2326aa7c6e16f19b"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.76.0/kit_v0.76.0_darwin_amd64.tar.gz"
      sha256 "b643c5c9c34d02f72a4a3b56584d8d93960b38d8b1dea2b9647cc6abdf6affd9"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.76.0/kit_v0.76.0_linux_arm64.tar.gz"
      sha256 "7c7bfdd144bb8fdbd4cfa37f597b9ce4eae370172ed34d286be6dab032baf081"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.76.0/kit_v0.76.0_linux_amd64.tar.gz"
      sha256 "6e564f4f0673a783e933ead6972374ef699317593fd785d4d78a45b2ba90e06b"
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
    assert_match "kit 0.76.0 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
