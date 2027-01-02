class M3uprune < Formula
  desc "Finds dead and double channels in an IPTV playlist without breaking the limits of the provider"
  homepage "https://github.com/umpty/m3uprune"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/m3uprune-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "fcf2434d822d67f85e33e9f1a305bc66b41a65000530000e902b05bdc867b759"
    sha256 cellar: :any_skip_relocation, big_sur: "3094698b4b6cfec3729f86bd55857109704533a2e45e2513971dc87b99a43497"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/m3uprune/releases/download/v0.1.0/m3uprune-v0.1.0-macos-aarch64.tar.gz"
      sha256 "d67f26b5511c0b828170b6201574b059f20f5b725b3f2b624141e01e984b336a"
    end
    on_intel do
      url "https://github.com/umpty/m3uprune/releases/download/v0.1.0/m3uprune-v0.1.0-macos-x86_64.tar.gz"
      sha256 "acfa338653e421c69531f1972d1e88beb84e0d4c3dca453c9bc1c7f8bd092770"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/m3uprune/releases/download/v0.1.0/m3uprune-v0.1.0-linux-aarch64.tar.gz"
      sha256 "eebbfbd07783dcb936f46cfb37d4d02e46755c52e7c7ce6786072514b34ed5ba"
    end
    on_intel do
      url "https://github.com/umpty/m3uprune/releases/download/v0.1.0/m3uprune-v0.1.0-linux-x86_64.tar.gz"
      sha256 "df12671960e3dd46136a32590983553a729f43630ddc0901d6b9c0b011cee9b6"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"m3uprune", "--version"
  end
end
