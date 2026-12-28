class Fileguard < Formula
  desc "Warns before a runaway program uses up the open files of a Mac, says which one it is, and ends it if you want that"
  homepage "https://github.com/umpty/fileguard"
  version "0.1.1"
  license "MIT"
  version_scheme 1

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/umpty/fileguard/releases/download/v0.1.1/fileguard-v0.1.1-macos-aarch64.tar.gz"
      sha256 "9879e9ad7df2060ffa8ac923743926d50cde688598573f17c631f116c47ac812"
    end
    on_intel do
      url "https://github.com/umpty/fileguard/releases/download/v0.1.1/fileguard-v0.1.1-macos-x86_64.tar.gz"
      sha256 "63168608298506415ec8c98dc48a7340c8fd4d5ac1bd09d05aa935478bc1a63d"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"fileguard", "--version"
  end
end
