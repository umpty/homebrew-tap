class Mailwhy < Formula
  desc "Reads one received message and shows why it was not trusted, with the DNS record that fixes it"
  homepage "https://github.com/umpty/mailwhy"
  version "0.1.1"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/mailwhy-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "4f7edfd44636311539919e852e6d10f04dfe882ebb50609170104eedb1230efc"
    sha256 cellar: :any_skip_relocation, big_sur: "944f1c1395ed8fd7521338a5ce52ab9d3ace7651aadd27ea0b2c0b67a360b821"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/mailwhy/releases/download/v0.1.1/mailwhy-v0.1.1-macos-aarch64.tar.gz"
      sha256 "ee3be4126d3be8d86b2b323c80a8ec849a2fdc5b3a7f4f24d5544e097b6ce8ce"
    end
    on_intel do
      url "https://github.com/umpty/mailwhy/releases/download/v0.1.1/mailwhy-v0.1.1-macos-x86_64.tar.gz"
      sha256 "c4ab93ff97ac6b71a04f10bccfbd0c0ca226f7306d8513e4503e4f98a347281e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/mailwhy/releases/download/v0.1.1/mailwhy-v0.1.1-linux-aarch64.tar.gz"
      sha256 "d446de187029be1d7958618ac4955e27fb5ca3e276b84d5a7a9b6ba702fceaa6"
    end
    on_intel do
      url "https://github.com/umpty/mailwhy/releases/download/v0.1.1/mailwhy-v0.1.1-linux-x86_64.tar.gz"
      sha256 "a593db292c84bf34a0adb5d72b11d71838eb52c7f7a35fc356531ca1433fc3f9"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"mailwhy", "--version"
  end
end
