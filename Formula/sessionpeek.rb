class Sessionpeek < Formula
  desc "Tells a developer what a session cookie or token of their own application is, what others can read in it and what is weak, without sending it anywhere"
  homepage "https://github.com/umpty/sessionpeek"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/sessionpeek-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "44c2512e5d456c9cdeea6add491ff75f625d1d6a097041580169a4b168ebc7e4"
    sha256 cellar: :any_skip_relocation, big_sur: "ec8499aeb8c57d373f6efd12da3bc542529cc1c17ec0b312ef08217c7066ce6b"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/sessionpeek/releases/download/v0.1.0/sessionpeek-v0.1.0-macos-aarch64.tar.gz"
      sha256 "b5c2afcf97e4f7d12a773ac12d4f6079785f027af648337eb60d79d3a597f964"
    end
    on_intel do
      url "https://github.com/umpty/sessionpeek/releases/download/v0.1.0/sessionpeek-v0.1.0-macos-x86_64.tar.gz"
      sha256 "51aeca56ab1cf4adc5447816b4274c77c7fb3dbac300c3d34187184728784613"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/sessionpeek/releases/download/v0.1.0/sessionpeek-v0.1.0-linux-aarch64.tar.gz"
      sha256 "a4b73276abcc99e915512d8e7f024d7d15bf48cf2711b9caa30dd0d7c4123c12"
    end
    on_intel do
      url "https://github.com/umpty/sessionpeek/releases/download/v0.1.0/sessionpeek-v0.1.0-linux-x86_64.tar.gz"
      sha256 "5acb33473d48a4c6c9b87814d4e78bbeb9673aa35cd373b42a67fa14ed9de33d"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"sessionpeek", "--version"
  end
end
