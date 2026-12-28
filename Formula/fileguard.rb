class Fileguard < Formula
  desc "Warns before a runaway program uses up the open files of a Mac, says which one it is, and ends it if you want that"
  homepage "https://github.com/umpty/fileguard"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/umpty/fileguard/releases/download/v0.1.0/fileguard-v0.1.0-macos-aarch64.tar.gz"
      sha256 "3f51dbed2fe2cd40fcf38629aeffade52194fe1c27e0dd1b9dc008d651a49f7d"
    end
    on_intel do
      url "https://github.com/umpty/fileguard/releases/download/v0.1.0/fileguard-v0.1.0-macos-x86_64.tar.gz"
      sha256 "0329453c98af5286cc734f1ed3206cf36cfb01bc7b61e1286c0b164fad55a112"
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
