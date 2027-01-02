class Formbox < Formula
  desc "Self hosted endpoint for the forms of static sites that stores every entry, sends it on and gives it back when it cannot"
  homepage "https://github.com/umpty/formbox"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/formbox-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "a670afadd041b9220b9fa606e7620eaee6ea5180b93b0f699d1fa07c0301a03f"
    sha256 cellar: :any_skip_relocation, big_sur: "b304cf246bc56c6acf8a6404c10d2ead52da7f48732b5452aea2c37833cd8d56"
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/umpty/formbox/releases/download/v0.1.0/formbox-v0.1.0-macos-aarch64.tar.gz"
      sha256 "1caae99b3a724b6c2a8f5a8d3b4c19602dfb381acd9a57b993b34f98b5061380"
    end
    on_intel do
      url "https://github.com/umpty/formbox/releases/download/v0.1.0/formbox-v0.1.0-macos-x86_64.tar.gz"
      sha256 "702d727d9d94265d01bc6076dc48756a9fae1494b87b224ee26f7924828c1977"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/formbox/releases/download/v0.1.0/formbox-v0.1.0-linux-aarch64.tar.gz"
      sha256 "ae3f258d7fa7f1196c8369bb1ef0f98015e36e961026c9eb6f5d784e8673023b"
    end
    on_intel do
      url "https://github.com/umpty/formbox/releases/download/v0.1.0/formbox-v0.1.0-linux-x86_64.tar.gz"
      sha256 "847ad04710281177f219ad2e5a5d4ebeec127707385a8543361a1870d91ccd4a"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"formbox", "--version"
  end
end
