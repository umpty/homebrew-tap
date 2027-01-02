class Gluepit < Formula
  desc "Leads an AI agent that probes your own website without permission into an endless trap and tells you its address"
  homepage "https://github.com/umpty/gluepit"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/gluepit-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b9a7ad78ec11703dea5fe1d864975e3d3c8ef9c66d1bca7202cae5e688fefbe0"
    sha256 cellar: :any_skip_relocation, big_sur: "d7071e1406107aec62004b0bcd8809e4f05282fc2760180ec8c617c18ac341a3"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/gluepit/releases/download/v0.1.0/gluepit-v0.1.0-macos-aarch64.tar.gz"
      sha256 "bbbf9f3bd8d7ad02942958d82eb57ea78c00f928caaf3114bfe2e3eefdcc1e4c"
    end
    on_intel do
      url "https://github.com/umpty/gluepit/releases/download/v0.1.0/gluepit-v0.1.0-macos-x86_64.tar.gz"
      sha256 "a078daa55b3baa6a156a98e8455371b12ec37119812e48b5afedfb29ce5e6566"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/gluepit/releases/download/v0.1.0/gluepit-v0.1.0-linux-aarch64.tar.gz"
      sha256 "fcf023dc982f03b03f511078ba254169bb3cdfc736ce55068bcdc47e4c5fa750"
    end
    on_intel do
      url "https://github.com/umpty/gluepit/releases/download/v0.1.0/gluepit-v0.1.0-linux-x86_64.tar.gz"
      sha256 "f07b26aba99396d3681b26ac22a5a22dbd8d313629333a3e4d375fee43254e53"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"gluepit", "--version"
  end
end
