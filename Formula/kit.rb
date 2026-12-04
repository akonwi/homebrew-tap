class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.71.0/kit_v0.71.0_darwin_arm64.tar.gz"
      sha256 "f56b3e4134489523431ec1003750941c052b957c591753e4b9c337a5a9dbc28a"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.71.0/kit_v0.71.0_darwin_amd64.tar.gz"
      sha256 "fdc895a949a24516839ed2d7dbfea3cfd9817a1705924405b5ce768bbfda10fc"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.71.0/kit_v0.71.0_linux_arm64.tar.gz"
      sha256 "d58b1d06a40af60d84c4f533b866dfe228d7cb51b087096b3a7867b86f725377"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.71.0/kit_v0.71.0_linux_amd64.tar.gz"
      sha256 "9274e2f4961dbdf891e69b561efa135700163c2bd794dccbf5f02aca2a92f1fc"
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
    assert_match "kit 0.71.0 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
