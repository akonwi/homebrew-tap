class Ard < Formula
  desc "Programming language and compiler"
  homepage "https://github.com/akonwi/ard"
  version "0.53.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/ard/releases/download/v0.53.0/ard_v0.53.0_darwin_arm64.tar.gz"
      sha256 "07ff9b72903ba11fc9ab6c479e1735f629844859687d9c2a4d14e24f8f297fa5"
    else
      url "https://github.com/akonwi/ard/releases/download/v0.53.0/ard_v0.53.0_darwin_amd64.tar.gz"
      sha256 "2d66790b5d3321c17ac5c3fa6f5cdfe3fdf6dbffcb24c8843b68421d55abaea2"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/ard/releases/download/v0.53.0/ard_v0.53.0_linux_arm64.tar.gz"
      sha256 "bfe235de5e28a4da41c2373511263d9dacc5ec671a801c9d2e48ce27e92aefaf"
    else
      url "https://github.com/akonwi/ard/releases/download/v0.53.0/ard_v0.53.0_linux_amd64.tar.gz"
      sha256 "634b312929afc76c0adef145e2cda4c5b4494358838be1eb804712023c56da35"
    end
  end

  def install
    bin.install "ard"
  end

  test do
    assert_match "v0.53.0", shell_output("#{bin}/ard version")
  end
end
