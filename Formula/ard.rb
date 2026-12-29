class Ard < Formula
  desc "Programming language and compiler"
  homepage "https://github.com/akonwi/ard"
  version "0.52.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/ard/releases/download/v0.52.0/ard_v0.52.0_darwin_arm64.tar.gz"
      sha256 "440ca89de35e9ed84d4947ad8402504a21cfe7207847a99351e80ea94a89816e"
    else
      url "https://github.com/akonwi/ard/releases/download/v0.52.0/ard_v0.52.0_darwin_amd64.tar.gz"
      sha256 "de3be6d733ec62329b73547db39a4af0dca0a0f87cf34615c1012f8e1ddf1a73"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/ard/releases/download/v0.52.0/ard_v0.52.0_linux_arm64.tar.gz"
      sha256 "a5b64254ab01e2cd10a7acd60ea0a435dcf2af2869f12519f319e3e15917e80a"
    else
      url "https://github.com/akonwi/ard/releases/download/v0.52.0/ard_v0.52.0_linux_amd64.tar.gz"
      sha256 "500a5dc67e8b01d95e3bd26aa6860699a54e66e71a88cc1956e0eb25d6e2828c"
    end
  end

  def install
    bin.install "ard"
  end

  test do
    assert_match "v0.52.0", shell_output("#{bin}/ard version")
  end
end
