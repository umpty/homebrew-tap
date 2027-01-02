class Goneclean < Formula
  desc "Removes applications from a Mac with everything that belongs to them, and puts them back when you change your mind"
  homepage "https://github.com/umpty/goneclean"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/goneclean-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "9c44dc47593c5a0ade5e9e5474b155d6b7de16fc5ead8dc6404d0fb6099adfe5"
    sha256 cellar: :any_skip_relocation, big_sur: "c8b3212de130066e5b907857532e1ecf11403b75d16f0566f3cf93e2ccf2773a"
  end

  depends_on :macos

  on_macos do
    depends_on macos: :sequoia

    url "https://github.com/umpty/goneclean/releases/download/v0.1.0/goneclean-v0.1.0-macos-universal.tar.gz"
    sha256 "6981b839a29ede533c8f28770100385fc7a39d76704fa4a2e8f3f1d8e18b7afe"
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"goneclean", "--version"
  end
end
