class Kit < Formula
  desc "Terminal-first coding agent"
  homepage "https://github.com/akonwi/kit"
  license "MIT"

  depends_on macos: :sonoma if OS.mac?

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/akonwi/kit/releases/download/v0.72.0/kit_v0.72.0_darwin_arm64.tar.gz"
      sha256 "78d7dba76548f2fda094d28e74e4ed45f39a1f6bda38ca5f017a23135f1e791c"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.72.0/kit_v0.72.0_darwin_amd64.tar.gz"
      sha256 "2f4cbcfb9afabbc95f7b44940d916e906d8d111db659779bfe56f0544cff0822"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akonwi/kit/releases/download/v0.72.0/kit_v0.72.0_linux_arm64.tar.gz"
      sha256 "5756ce50a4e66b0fd765c5d949b4e61cd85a9662876d59bc2e066a85284e00bb"
    else
      url "https://github.com/akonwi/kit/releases/download/v0.72.0/kit_v0.72.0_linux_amd64.tar.gz"
      sha256 "e1ee3ae1f685ee492465fe95e7ba3aac6e7b6a83df69d29c8a95d84a30f127d0"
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
    assert_match "kit 0.72.0 (", shell_output("#{bin}/kit version")
    assert_match "Manage the local Kit server", shell_output("#{bin}/kit server --help")
  end
end
