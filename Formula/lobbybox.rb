class Lobbybox < Formula
  desc "Rooms and high scores for small browser games from one program and a few lines of JavaScript"
  homepage "https://github.com/umpty/lobbybox"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/lobbybox-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e686f0b7ff4f83becae11abb96549c4a48f65ec564f2368b7c9868b3300a95cd"
    sha256 cellar: :any_skip_relocation, big_sur: "af74c2017e381c5bc7ac94b26eb4331f3484c0693b89ea064c9c72a9fbdb1099"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/lobbybox/releases/download/v0.1.0/lobbybox-v0.1.0-macos-aarch64.tar.gz"
      sha256 "5f62d58d4dbec878d1d1016ac6ae7eefaf92d7d1854da0abb1773dc8566e063c"
    end
    on_intel do
      url "https://github.com/umpty/lobbybox/releases/download/v0.1.0/lobbybox-v0.1.0-macos-x86_64.tar.gz"
      sha256 "84ddde17e97b346717521e0368d5d04064a331b4383c6eac7f73651be0c75038"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/lobbybox/releases/download/v0.1.0/lobbybox-v0.1.0-linux-aarch64.tar.gz"
      sha256 "c7bce91fabecf9a94ad3e4fb40baa6644967521edf8546fa7db51f0563d787f5"
    end
    on_intel do
      url "https://github.com/umpty/lobbybox/releases/download/v0.1.0/lobbybox-v0.1.0-linux-x86_64.tar.gz"
      sha256 "fa367162efde4148783af7448bbb0420ee05cb259bba39bca846496412ebed02"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"lobbybox", "--version"
  end
end
