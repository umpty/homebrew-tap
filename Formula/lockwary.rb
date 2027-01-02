class Lockwary < Formula
  desc "Shows which changes in a lock file an ordinary update cannot explain, without internet"
  homepage "https://github.com/umpty/lockwary"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/lockwary-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "64f19f532248182cb4d64b1d9371bab8e804dddf03197cab151b8bfb0353c5e2"
    sha256 cellar: :any_skip_relocation, big_sur: "a1248e32bcf2c3ee229a804a1bd3f0d8a6e6355a970e8bf0fbe4353efd686ef1"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/lockwary/releases/download/v0.1.0/lockwary-v0.1.0-macos-aarch64.tar.gz"
      sha256 "7433d4147c79a182d20b1dcceff135977c9c6433a0a0f42dc8d1e04246bf372c"
    end
    on_intel do
      url "https://github.com/umpty/lockwary/releases/download/v0.1.0/lockwary-v0.1.0-macos-x86_64.tar.gz"
      sha256 "ff9a81b403ee57afaaa8d8170206d7330610b3e2a5e01a6b908924f136d79f6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/lockwary/releases/download/v0.1.0/lockwary-v0.1.0-linux-aarch64.tar.gz"
      sha256 "a5e2755f35c96f7958a33ec76befc53aa991d33f5b856a4461085a28b740e457"
    end
    on_intel do
      url "https://github.com/umpty/lockwary/releases/download/v0.1.0/lockwary-v0.1.0-linux-x86_64.tar.gz"
      sha256 "22098e79788ad3159b935726525577a7650343d03679ccf6088d3c4e8a539cff"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"lockwary", "--version"
  end
end
