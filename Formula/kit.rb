class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.80.1/kit_v0.80.1_darwin_arm64.tar.gz"
      sha256 "1f4c5fea295fb24dcecc65cac80814d3d245ef1a3d2b76dadd30394bb864c32b"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.80.1/kit_v0.80.1_darwin_amd64.tar.gz"
      sha256 "0d3c6f764c50dfebf555a109e5e903fb6f2e9fdc03fc237d2de1d5bdfeb8aa81"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.80.1/kit_v0.80.1_linux_arm64.tar.gz"
      sha256 "c5e2a1af182969edad401c8166e21701ac139190df26dcae873b4cb79a50d971"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.80.1/kit_v0.80.1_linux_amd64.tar.gz"
      sha256 "1a62ce64545318a5567f506a3bab6146242eb9ddaca008e9e373ce3c628bff01"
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
    assert_match "kit 0.80.1 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
