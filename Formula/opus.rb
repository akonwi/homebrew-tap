class Opus < Formula
  desc "Modal terminal text editor"
  homepage "https://github.com/akonwi/opus"
  url "https://github.com/akonwi/opus/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "f819d1135a18ae47008079a9be3102466b73e82cc53c0d19bf3c29b0b20a9e16"
  license "MIT"

  depends_on "go" => :build
  depends_on "akonwi/tap/ard" => :build

  on_linux do
    depends_on "gcc" => :build
  end

  def install
    ENV["CGO_ENABLED"] = "1"
    system "ard", "build", "main.ard", "--out", "opus"
    bin.install "opus"
  end

  test do
    assert_predicate bin/"opus", :executable?
  end
end
