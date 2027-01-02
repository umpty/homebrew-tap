class Nookshot < Formula
  desc "Takes screenshots and screen recordings on macOS from the menu bar, marks them up at once and keeps everything on the Mac"
  homepage "https://github.com/umpty/nookshot"
  version "0.3.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/nookshot-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "c41f0683b8a0d3946f13ffebf213b0db1504892a2b15da92355c461d7a2a92fc"
    sha256 cellar: :any_skip_relocation, big_sur: "c41f0683b8a0d3946f13ffebf213b0db1504892a2b15da92355c461d7a2a92fc"
  end

  depends_on :macos

  on_macos do
    depends_on macos: :sequoia

    url "https://github.com/umpty/nookshot/releases/download/v0.3.0/nookshot-v0.3.0-macos-universal.tar.gz"
    sha256 "034fa0371b7bdd8964b6d74ddb91f93057620d6a1866cf1245c8ea1b845be714"
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"nookshot", "--version"
  end
end
