class Guidemend < Formula
  desc "Merges TV guides in XMLTV format and repairs their times and channel names"
  homepage "https://github.com/umpty/guidemend"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/umpty/guidemend/releases/download/v0.1.0/guidemend-v0.1.0-macos-aarch64.tar.gz"
      sha256 "cbbf8fdb9c229e63d9dde4bd0dc89459e086b8a3ceaac135fdffdf1232932dcc"
    end
    on_intel do
      url "https://github.com/umpty/guidemend/releases/download/v0.1.0/guidemend-v0.1.0-macos-x86_64.tar.gz"
      sha256 "1aed24750bf007d4c3dff38f3ad584dd6f3e2e58893adf0211519811558be23a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/guidemend/releases/download/v0.1.0/guidemend-v0.1.0-linux-aarch64.tar.gz"
      sha256 "e26e1cd6dbfb0f9a12fc87031d9acb665ebe0dbbdd795dfed48a65ecedb65dde"
    end
    on_intel do
      url "https://github.com/umpty/guidemend/releases/download/v0.1.0/guidemend-v0.1.0-linux-x86_64.tar.gz"
      sha256 "6c562ddcee5060ef5874fc392154e7af4e1a7c5a697273d1366a246ba115d0ff"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"guidemend", "--version"
  end
end
