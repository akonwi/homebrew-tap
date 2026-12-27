class Opus < Formula
  desc "Modal terminal text editor"
  homepage "https://github.com/akonwi/opus"
  url "https://github.com/akonwi/opus/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "e2aed9ccbbc64f464f8975547fd7b1a1ad8cd4092575207ff3b4aa6026b9eed0"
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
