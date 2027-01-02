class Hardfold < Formula
  desc "Finds duplicate files in directory trees and safely replaces them by hard links"
  homepage "https://github.com/umpty/hardfold"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/hardfold-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "83270901c3663a646ab0310695678c8265a5b2cbf6cfae0876e58b0ba2aab44a"
    sha256 cellar: :any_skip_relocation, big_sur: "0bbda55d1c62289f5f181a48c37f3bed05bc56983739d029eee9c52353702b40"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/hardfold/releases/download/v0.1.0/hardfold-v0.1.0-macos-aarch64.tar.gz"
      sha256 "8be531a0b994d131097d815bfa71a5dca8a0893718c408289311fef945c79d77"
    end
    on_intel do
      url "https://github.com/umpty/hardfold/releases/download/v0.1.0/hardfold-v0.1.0-macos-x86_64.tar.gz"
      sha256 "029812b9e9b54ef59978825087cd4c905ce8556ac7b372a7ba967c0958426177"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/hardfold/releases/download/v0.1.0/hardfold-v0.1.0-linux-aarch64.tar.gz"
      sha256 "7bba4673ea7412a3f70ebc765a4e008086bd942469c171c98e4fd09ddced1fd3"
    end
    on_intel do
      url "https://github.com/umpty/hardfold/releases/download/v0.1.0/hardfold-v0.1.0-linux-x86_64.tar.gz"
      sha256 "cdac654197e49d4f94c8d115014cfde1598c566c84f4b648e5f23a804a590a14"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"hardfold", "--version"
  end
end
