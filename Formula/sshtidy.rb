class Sshtidy < Formula
  desc "Shows which SSH keys still open an account, which show no sign of use and which are weak"
  homepage "https://github.com/umpty/sshtidy"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/sshtidy-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f066eeefd670ce446e5cbe3ef002ac8fd1ab4e92d4f6eea559ccdcb3d45b486a"
    sha256 cellar: :any_skip_relocation, big_sur: "26229f2245bafdf06e8c22d8df6899de833f52359819ddff8efc277496bb4e7f"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/sshtidy/releases/download/v0.1.0/sshtidy-v0.1.0-macos-aarch64.tar.gz"
      sha256 "7723950cbc62c72c92e4b64d342e19554dc7b05cf3fceb5127c156afaa7f01fb"
    end
    on_intel do
      url "https://github.com/umpty/sshtidy/releases/download/v0.1.0/sshtidy-v0.1.0-macos-x86_64.tar.gz"
      sha256 "29687d5646be0ad4b929d4b7a22e039f3be2f31a10b9b6deda03682ad707e913"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/sshtidy/releases/download/v0.1.0/sshtidy-v0.1.0-linux-aarch64.tar.gz"
      sha256 "44c6ee0e9ad3f41eabd2e1af50e28390ea9bc7a1d7e04e3250a83de9fa788225"
    end
    on_intel do
      url "https://github.com/umpty/sshtidy/releases/download/v0.1.0/sshtidy-v0.1.0-linux-x86_64.tar.gz"
      sha256 "8ec533fa17cb367a4f028bea08dfd043a74cf188277367a14aac0a42c523849e"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"sshtidy", "--version"
  end
end
