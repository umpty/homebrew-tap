class Canary < Formula
  desc "Reports its version and system, to prove that umpty programs install and update"
  homepage "https://github.com/umpty/canary"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/umpty/canary/releases/download/v0.1.2/canary-v0.1.2-macos-aarch64.tar.gz"
      sha256 "f4c0ba12e978a3fea05af16743760f08c9c1176902e92a49c33258c0add59b11"
    end
    on_intel do
      url "https://github.com/umpty/canary/releases/download/v0.1.2/canary-v0.1.2-macos-x86_64.tar.gz"
      sha256 "a77a51a2ca21728e43ff48aa2481b4230f69d0cc3ebaa4b3bb3611bc198e9c72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/canary/releases/download/v0.1.2/canary-v0.1.2-linux-aarch64.tar.gz"
      sha256 "e24cfc208a6bd099dd5ceef3f6ad792da2bba6ebbf6c1131d909fd3be3c1efa6"
    end
    on_intel do
      url "https://github.com/umpty/canary/releases/download/v0.1.2/canary-v0.1.2-linux-x86_64.tar.gz"
      sha256 "a22f29af8c87d39e0271e1ac4cc495291398bf38b767fff75eb6f8240d160bc2"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
  end

  test do
    system bin/"canary", "--version"
  end
end
