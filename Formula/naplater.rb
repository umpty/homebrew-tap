class Naplater < Formula
  desc "Keeps a Mac awake for as long as you say or until something ends, and shows what else keeps it awake"
  homepage "https://github.com/umpty/naplater"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/naplater-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "c1cacad9b62eb9d4b2fda248ebbd2bc61a336914ad618f4bc551d058890e343c"
    sha256 cellar: :any_skip_relocation, big_sur: "c1cacad9b62eb9d4b2fda248ebbd2bc61a336914ad618f4bc551d058890e343c"
  end

  depends_on :macos

  on_macos do
    depends_on macos: :sequoia

    url "https://github.com/umpty/naplater/releases/download/v0.1.0/naplater-v0.1.0-macos-universal.tar.gz"
    sha256 "8998986bae94b7086503d4a8fff4b00b25075e5d7cbb93689206c694899bb20e"
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"naplater", "--version"
  end
end
