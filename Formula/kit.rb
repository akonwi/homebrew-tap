class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.69.0/kit_v0.69.0_darwin_arm64.tar.gz"
      sha256 "7b94356364f5fec313e2e551aa3da28311e764fc7b884b5792655ac01b49654e"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.69.0/kit_v0.69.0_darwin_amd64.tar.gz"
      sha256 "94cc46a7876a648566480518b85ae876f8ecf3b23614749aa20c6f24f4ce8490"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.69.0/kit_v0.69.0_linux_arm64.tar.gz"
      sha256 "3c22368bd2a7d707837dc3fcb2496de2ec84d8c691cf26ff2a173547092a341c"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.69.0/kit_v0.69.0_linux_amd64.tar.gz"
      sha256 "240c95ab1ba9d6b312b53eebd43d3080c4e322b75827b727823954d472bedb75"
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
    assert_match "kit 0.69.0 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
