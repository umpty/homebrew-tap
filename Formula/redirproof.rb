class Redirproof < Formula
  desc "Tests after a website move whether every old address leads straight to the right new one"
  homepage "https://github.com/umpty/redirproof"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/redirproof-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "048025e1ece24dfc48a908bf79534f70e778c36f763ecfb265ad865dd5d6d74d"
    sha256 cellar: :any_skip_relocation, big_sur: "1deb9c0a9d37e3f9bedbb0c8fcadd5e0ab5d45fb7b8e4cae0ce744241bc39281"
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/umpty/redirproof/releases/download/v0.1.0/redirproof-v0.1.0-macos-aarch64.tar.gz"
      sha256 "900f072241bc42ff85d6010040ba04ea7b1ded9d4e3b873464b7a96c96c7144d"
    end
    on_intel do
      url "https://github.com/umpty/redirproof/releases/download/v0.1.0/redirproof-v0.1.0-macos-x86_64.tar.gz"
      sha256 "3f8994ebb6a402697b83ce887ee34360a28cc2addcff81d0ef3149f0ff18f9c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/redirproof/releases/download/v0.1.0/redirproof-v0.1.0-linux-aarch64.tar.gz"
      sha256 "37f9ad24040d39b24cdec9d46ff1df36aa4d95cbfe2da35af395bffd845e8892"
    end
    on_intel do
      url "https://github.com/umpty/redirproof/releases/download/v0.1.0/redirproof-v0.1.0-linux-x86_64.tar.gz"
      sha256 "baa8fdebf8291f1e3c0cc296a86de6de798058d78d78e77fd79c006643397975"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"redirproof", "--version"
  end
end
