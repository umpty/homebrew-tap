class Dumpmask < Formula
  desc "Turns a MySQL or MariaDB dump into one with invented data in which every relation still holds"
  homepage "https://github.com/umpty/dumpmask"
  version "0.1.1"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/dumpmask-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "2f1b9cd467ab16bde6e5ecc183dd163201f7c501ef37918670eb22a680c4d913"
    sha256 cellar: :any_skip_relocation, big_sur: "f45f49bf200028de591319246b56bd63dd2565ed6baab16ae457ec9cfefd59a1"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/dumpmask/releases/download/v0.1.1/dumpmask-v0.1.1-macos-aarch64.tar.gz"
      sha256 "3ce94a008afc4c2dae12b0260ee6794b031ab1b5732bb3b88e570b0c1fecca73"
    end
    on_intel do
      url "https://github.com/umpty/dumpmask/releases/download/v0.1.1/dumpmask-v0.1.1-macos-x86_64.tar.gz"
      sha256 "c97b52789598dd447a989f09c829e76404fb535312bf8fb7403174879246bba5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/dumpmask/releases/download/v0.1.1/dumpmask-v0.1.1-linux-aarch64.tar.gz"
      sha256 "7ad4441993eac97b2667672090e6654142669985fe81d75b03f7ad70bb0e5ebc"
    end
    on_intel do
      url "https://github.com/umpty/dumpmask/releases/download/v0.1.1/dumpmask-v0.1.1-linux-x86_64.tar.gz"
      sha256 "74ddb65e7e6acda828c4488d999d23901bd9d7b1278f7c80a16f626cdf184297"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"dumpmask", "--version"
  end
end
