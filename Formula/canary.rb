class Canary < Formula
  desc "Reports its version and system, to prove that umpty programs install and update"
  homepage "https://github.com/umpty/canary"
  version "0.1.4"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/canary-0.1.4"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3a8509434152e34e217ad42c61559b9239c267e21bbb43fdc1ad31559e5fa397"
    sha256 cellar: :any_skip_relocation, big_sur: "40c1835ae5df81812126bacde6f3bc12e3d4cc9f721b37ffe06fe45817de307c"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/canary/releases/download/v0.1.4/canary-v0.1.4-macos-aarch64.tar.gz"
      sha256 "1fbd40d3db08223743e06613a2291b497fd56556bfff2350a204177e60c65948"
    end
    on_intel do
      url "https://github.com/umpty/canary/releases/download/v0.1.4/canary-v0.1.4-macos-x86_64.tar.gz"
      sha256 "41a385fba9f3294abdb6cf7a370de08b01982791153e12f9cf757d3af03c427d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/canary/releases/download/v0.1.4/canary-v0.1.4-linux-aarch64.tar.gz"
      sha256 "2eb335824eb172d7483d2cf781f1d8b05a3cfecd2c575b05cab99a98cd29c3bb"
    end
    on_intel do
      url "https://github.com/umpty/canary/releases/download/v0.1.4/canary-v0.1.4-linux-x86_64.tar.gz"
      sha256 "04aab60a2bd81ecc8c58a7d7ec51f39dd9b3920b5e6e6acbc12e3dfe23e6ec05"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"canary", "--version"
  end
end
