class Testsuspect < Formula
  desc "Finds which test makes another test fail, and tells a real order dependency from plain randomness"
  homepage "https://github.com/umpty/testsuspect"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/testsuspect-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "422917a21ea3a7c0ed74f9d30261ab04ca158b3416fc810cea6915600744ba9d"
    sha256 cellar: :any_skip_relocation, big_sur: "d174446c24e6ce9216ae18ad294015d4d86f43329c6f3c88eba5ffcc67b97a94"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/testsuspect/releases/download/v0.1.0/testsuspect-v0.1.0-macos-aarch64.tar.gz"
      sha256 "f79f9bbba246f304afa5ef520d08177c560f0d0cc8c050e9ce25c1d6ad3f73b8"
    end
    on_intel do
      url "https://github.com/umpty/testsuspect/releases/download/v0.1.0/testsuspect-v0.1.0-macos-x86_64.tar.gz"
      sha256 "7464d3287ba33952f82e59616ac03cb516ba8d59cb40af60253d7987dc1eef31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/testsuspect/releases/download/v0.1.0/testsuspect-v0.1.0-linux-aarch64.tar.gz"
      sha256 "5043c36f2b40ed4467def5fe3e014fabdb4b7d80a913b15e8ce44ec49a171a60"
    end
    on_intel do
      url "https://github.com/umpty/testsuspect/releases/download/v0.1.0/testsuspect-v0.1.0-linux-x86_64.tar.gz"
      sha256 "cf0319fbf6040e30bbfca8fb5485de880564ac981fd97f3b51426bc78fc25656"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"testsuspect", "--version"
  end
end
