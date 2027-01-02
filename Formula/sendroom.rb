class Sendroom < Formula
  desc "Self hosted sending and receiving of large files, encrypted before they leave the sender, with uploads and downloads that resume"
  homepage "https://github.com/umpty/sendroom"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/sendroom-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "709bcdebc8d73a69a1fbb785e7448251500e8d75f7a6aa41d7e2d1a55344ee67"
    sha256 cellar: :any_skip_relocation, big_sur: "874b161fd3df58017dcaa0f72c6dda76f0bf4277221f1dbc9daac75904099c48"
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/umpty/sendroom/releases/download/v0.1.0/sendroom-v0.1.0-macos-aarch64.tar.gz"
      sha256 "ca2d06d226b4aadcaf909acd975bff6a6a41ba8dff9242936cc0876440b72618"
    end
    on_intel do
      url "https://github.com/umpty/sendroom/releases/download/v0.1.0/sendroom-v0.1.0-macos-x86_64.tar.gz"
      sha256 "91199b925372f20ce57d90a8640a1ff499918cc62fe1fc0da3332eff95036d93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/sendroom/releases/download/v0.1.0/sendroom-v0.1.0-linux-aarch64.tar.gz"
      sha256 "15417cdaaf261e3cecebfa1daf7cd9616a8d1181f87a7609fcdee4b92729278d"
    end
    on_intel do
      url "https://github.com/umpty/sendroom/releases/download/v0.1.0/sendroom-v0.1.0-linux-x86_64.tar.gz"
      sha256 "6a8de758fbefec1c48add60b5d089c075a021678b35a60bd57ceade248ed99a9"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"sendroom", "--version"
  end
end
