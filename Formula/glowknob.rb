class Glowknob < Formula
  desc "Sets the resolution, refresh rate and brightness of every display from the menu bar of macOS"
  homepage "https://github.com/umpty/glowknob"
  version "0.1.1"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/glowknob-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d42c0441baba0411241c602c5a21a0050cea4b9aa475dd53ddaf8baf322aae3b"
    sha256 cellar: :any_skip_relocation, big_sur: "d42c0441baba0411241c602c5a21a0050cea4b9aa475dd53ddaf8baf322aae3b"
  end

  depends_on :macos

  on_macos do
    depends_on macos: :sequoia

    url "https://github.com/umpty/glowknob/releases/download/v0.1.1/glowknob-v0.1.1-macos-universal.tar.gz"
    sha256 "1f8e33a9e75e4144229854bde606d1c10d23b768674e77df02f7604130de9b5a"
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"glowknob", "--version"
  end
end
