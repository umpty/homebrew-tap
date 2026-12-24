class Canary < Formula
  desc "Reports its version and system, to prove that umpty programs install and update"
  homepage "https://github.com/umpty/canary"
  version "0.1.3"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/umpty/canary/releases/download/v0.1.3/canary-v0.1.3-macos-aarch64.tar.gz"
      sha256 "285af0cdb1424d2f9848d348ec92fc68269c31e8d64f04f87284df7c060d197d"
    end
    on_intel do
      url "https://github.com/umpty/canary/releases/download/v0.1.3/canary-v0.1.3-macos-x86_64.tar.gz"
      sha256 "d19b009fe1a823162259fb8d923167eedb500d19387b0fa69c68a6253b8aebcc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/canary/releases/download/v0.1.3/canary-v0.1.3-linux-aarch64.tar.gz"
      sha256 "881256fbd931d3c712476bd83d919c91fe0a949dcea24154bc536922dd55e9d7"
    end
    on_intel do
      url "https://github.com/umpty/canary/releases/download/v0.1.3/canary-v0.1.3-linux-x86_64.tar.gz"
      sha256 "4f9ee10da515828d668ff506ff7b2621046ae7961085518664ed664eb2ce3ec9"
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
