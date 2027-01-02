class Goneclean < Formula
  desc "Removes applications from a Mac with everything that belongs to them, and puts them back when you change your mind"
  homepage "https://github.com/umpty/goneclean"
  version "0.1.1"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/goneclean-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8a9eab3805060f511524fcc50e37490bb099f873b0e04a41fb2ae7757f3657fb"
    sha256 cellar: :any_skip_relocation, big_sur: "0ba33b527053810ef3bf3735f79e91fb9852b385d6b88bd7b29a919d4e896e1d"
  end

  depends_on :macos

  on_macos do
    depends_on macos: :sequoia

    url "https://github.com/umpty/goneclean/releases/download/v0.1.1/goneclean-v0.1.1-macos-universal.tar.gz"
    sha256 "74e5d54f761ee2ebe3ce90ada4a38ceee7cc4a0050f17612eb0993c52c82e339"
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"goneclean", "--version"
  end
end
