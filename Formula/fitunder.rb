class Fitunder < Formula
  desc "Makes a video, image, audio file or PDF fit under a size limit, with the best quality that fits"
  homepage "https://github.com/umpty/fitunder"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/fitunder-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "a475f1237a179ef77b9eb43e33eb123d2a513745ffeb6689ebd55e0e8ac921cf"
    sha256 cellar: :any_skip_relocation, big_sur: "87c3012fc9ee427fcfada6d63b329f718f8cc8962626d77afb19027edfbe09b8"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/fitunder/releases/download/v0.1.0/fitunder-v0.1.0-macos-aarch64.tar.gz"
      sha256 "6d89b5d5876094bd41cfa208d31c73e04e2dce4a5176104432534caafd1e172e"
    end
    on_intel do
      url "https://github.com/umpty/fitunder/releases/download/v0.1.0/fitunder-v0.1.0-macos-x86_64.tar.gz"
      sha256 "910ee9e34c45f1e6599ced4f623b774c3dc238d439159977a40ae972fdb37f05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/fitunder/releases/download/v0.1.0/fitunder-v0.1.0-linux-aarch64.tar.gz"
      sha256 "decb30863c9d3ca4344e54a813b2069dc5c6d2d881e05c7933f134d5e803d57b"
    end
    on_intel do
      url "https://github.com/umpty/fitunder/releases/download/v0.1.0/fitunder-v0.1.0-linux-x86_64.tar.gz"
      sha256 "3320116ac96a416dc178e0ea13b47d01b3bcfbbe8922bf6f132fd7affce6e2d5"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"fitunder", "--version"
  end
end
