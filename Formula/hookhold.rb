class Hookhold < Formula
  desc "Self hosted inbox that keeps every webhook exactly as it came, forwards it with retries and replays it later"
  homepage "https://github.com/umpty/hookhold"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/hookhold-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "daf8efd35bce50fe5ba9000e41de7e2576c5b56bd87d92fd50186786eb50af87"
    sha256 cellar: :any_skip_relocation, big_sur: "4cf3c30956bf12efeca4659ca6981720000f7a646dcd29178390beda7551de69"
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/umpty/hookhold/releases/download/v0.1.0/hookhold-v0.1.0-macos-aarch64.tar.gz"
      sha256 "7879339a185c11102da87687ebb11f7f37ef66db58b1923ed178b3892653d332"
    end
    on_intel do
      url "https://github.com/umpty/hookhold/releases/download/v0.1.0/hookhold-v0.1.0-macos-x86_64.tar.gz"
      sha256 "321b2bceccf58f1b06daa0a0f9462378217812a5f15393c37468ceed8a3da54c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/hookhold/releases/download/v0.1.0/hookhold-v0.1.0-linux-aarch64.tar.gz"
      sha256 "11b8b4b3db21fba2c2fff338c207802736227ca4bc14cfa0cdb5a7367fb1a5a3"
    end
    on_intel do
      url "https://github.com/umpty/hookhold/releases/download/v0.1.0/hookhold-v0.1.0-linux-x86_64.tar.gz"
      sha256 "018075531b1c1ae0518f4871684b817e3fa3fbd15e21b945f072f42e7916a1be"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"hookhold", "--version"
  end
end
