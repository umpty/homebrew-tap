class Envstray < Formula
  desc "Finds environment variables that code uses and nothing defines, that are defined and never used, or that the example file leaves out"
  homepage "https://github.com/umpty/envstray"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/envstray-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "0d5893809e16600ef0cf5d704f87f3d6fe62adcaa148a6ebb75bd9365421d42f"
    sha256 cellar: :any_skip_relocation, big_sur: "5c850c9d0338aecfd86f70d5cd607b29a637d1a507f517bbb4b147d31c19c5cc"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/envstray/releases/download/v0.1.0/envstray-v0.1.0-macos-aarch64.tar.gz"
      sha256 "ca4b3c8a2b2a9ca50b545aefc56a657cfe53a7d10d933c551e85f1d08159f233"
    end
    on_intel do
      url "https://github.com/umpty/envstray/releases/download/v0.1.0/envstray-v0.1.0-macos-x86_64.tar.gz"
      sha256 "9ebd132db97d17fbae88ccf49e101d551ab5f75b865bf72f5ed1064d74b6f445"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/envstray/releases/download/v0.1.0/envstray-v0.1.0-linux-aarch64.tar.gz"
      sha256 "07d469fb236ad46e48da7572f9a0762d477a6ac2b65b5697ce0d76ddf5e542f4"
    end
    on_intel do
      url "https://github.com/umpty/envstray/releases/download/v0.1.0/envstray-v0.1.0-linux-x86_64.tar.gz"
      sha256 "cc95349f182e4fd66b85ad5385e0c5e5a8efbff65691f6623eef1ec08c0467a9"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"envstray", "--version"
  end
end
