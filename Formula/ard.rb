class Ard < Formula
  desc "Programming language and compiler"
  homepage "https://github.com/akonwi/ard"
  version "0.51.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/ard/releases/download/v0.51.0/ard_v0.51.0_darwin_arm64.tar.gz"
      sha256 "ea0e92f50c561e944bf4e3ea6f3aa6424a52e038f04c40117c46cf815d47d899"
    else
      url "https://github.com/akonwi/ard/releases/download/v0.51.0/ard_v0.51.0_darwin_amd64.tar.gz"
      sha256 "f0ffb6e5d4cccfe74f60b95295913389c2a4e4502f8f736878a432ea958c4adb"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/ard/releases/download/v0.51.0/ard_v0.51.0_linux_arm64.tar.gz"
      sha256 "432947b35b27e7c7cc23200552d0081d3d139d33dfec0de4344c08f96597ebe8"
    else
      url "https://github.com/akonwi/ard/releases/download/v0.51.0/ard_v0.51.0_linux_amd64.tar.gz"
      sha256 "d63272f94366614bcf99efa733d5fd89b6b293f60414b122d0f43153cef267a2"
    end
  end

  def install
    bin.install "ard"
  end

  test do
    assert_match "v0.51.0", shell_output("#{bin}/ard version")
  end
end
