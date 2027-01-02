class Openthat < Formula
  desc "Opens applications, settings and files from one line, calculates, keeps a clipboard history and snippets, and arranges windows, for macOS"
  homepage "https://github.com/umpty/openthat"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/openthat-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6a45abed3502af8f304dfa41b9f7ef3b24fe3cb2af2af5583832807b4e7630f4"
    sha256 cellar: :any_skip_relocation, big_sur: "6a45abed3502af8f304dfa41b9f7ef3b24fe3cb2af2af5583832807b4e7630f4"
  end

  depends_on :macos

  on_macos do
    depends_on macos: :sequoia

    url "https://github.com/umpty/openthat/releases/download/v0.1.0/openthat-v0.1.0-macos-universal.tar.gz"
    sha256 "4440e7801c6aff0416e2a5f962c50bf0f9b5062d7374487c299fc5392294d07a"
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"openthat", "--version"
  end
end
