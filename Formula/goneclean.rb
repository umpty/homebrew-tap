class Goneclean < Formula
  desc "Removes applications from a Mac with everything that belongs to them, and puts them back when you change your mind"
  homepage "https://github.com/umpty/goneclean"
  version "0.1.2"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/goneclean-0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "eb98c1629711014cd7c652972e585fc2307c619108ee4e0923b8247ee41a383f"
    sha256 cellar: :any_skip_relocation, big_sur: "498ed714fae3b941f10a040936227eb58cf8206262f27ac7f3fc5d2dd6fbc118"
  end

  depends_on :macos

  on_macos do
    depends_on macos: :sequoia

    url "https://github.com/umpty/goneclean/releases/download/v0.1.2/goneclean-v0.1.2-macos-universal.tar.gz"
    sha256 "9f3036f9bee34c804003efa6513a3a57702f654789b4e438e66729f3f82ae54c"
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"goneclean", "--version"
  end
end
