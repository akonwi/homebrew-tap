class Ard < Formula
  desc "Programming language and compiler"
  homepage "https://github.com/akonwi/ard"
  version "0.50.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/ard/releases/download/v0.50.0/ard_v0.50.0_darwin_arm64.tar.gz"
      sha256 "bfc328036266cc744228ad9089a1f159169c1b11e6ea2757bd494481987bdad6"
    else
      url "https://github.com/akonwi/ard/releases/download/v0.50.0/ard_v0.50.0_darwin_amd64.tar.gz"
      sha256 "a6b5773c92880d0ea96659df6d97fdd922378c220349c9518ff0e34f038941cd"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/ard/releases/download/v0.50.0/ard_v0.50.0_linux_arm64.tar.gz"
      sha256 "cbddbd51437f43d590d43939c2411d520d01ce7dda6ea2b30e6498ed5c261555"
    else
      url "https://github.com/akonwi/ard/releases/download/v0.50.0/ard_v0.50.0_linux_amd64.tar.gz"
      sha256 "41142a2056edfa366c280cc63b42647964c1d2a6df11b83a209793ae64014c74"
    end
  end

  def install
    bin.install "ard"
  end

  test do
    assert_match "v0.50.0", shell_output("#{bin}/ard version")
  end
end
