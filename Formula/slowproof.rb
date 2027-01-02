class Slowproof < Formula
  desc "Measures an internet connection for weeks and writes a report that says what was measured and what could have disturbed it"
  homepage "https://github.com/umpty/slowproof"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/slowproof-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "eabc5dc0fb732d87adadaab66f12ace0570622ebc3f7861f9b6a95d839976cf6"
    sha256 cellar: :any_skip_relocation, big_sur: "f86d60c57fd8db70d57ca6ab4676b7dc493fca81934dba41674024285308cda3"
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/umpty/slowproof/releases/download/v0.1.0/slowproof-v0.1.0-macos-aarch64.tar.gz"
      sha256 "378d373984a30e8d5d58ffe0b69646efd490c00ec0ff0e5eddc09e66ae7159c0"
    end
    on_intel do
      url "https://github.com/umpty/slowproof/releases/download/v0.1.0/slowproof-v0.1.0-macos-x86_64.tar.gz"
      sha256 "25bec3ef043363e9523a608e0ec63289e89d3a07059a0676b1e063c71db1591c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/slowproof/releases/download/v0.1.0/slowproof-v0.1.0-linux-aarch64.tar.gz"
      sha256 "0d5984d640fda66492f96e6d648ad549cd928ad38e8936353378887ae2ecea27"
    end
    on_intel do
      url "https://github.com/umpty/slowproof/releases/download/v0.1.0/slowproof-v0.1.0-linux-x86_64.tar.gz"
      sha256 "90c335c9f33ead5d2c3cb6fc7f878861600483845b4d58a3207a8d66a99f3ca2"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"slowproof", "--version"
  end
end
