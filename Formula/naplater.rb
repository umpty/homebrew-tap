class Naplater < Formula
  desc "Keeps a Mac awake for as long as you say or until something ends, and shows what else keeps it awake"
  homepage "https://github.com/umpty/naplater"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  depends_on :macos

  on_macos do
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
