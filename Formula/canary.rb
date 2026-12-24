class Canary < Formula
  desc "Reports its version and system, to prove that umpty programs install and update"
  homepage "https://github.com/umpty/canary"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/umpty/canary/releases/download/v0.1.1/canary-v0.1.1-macos-aarch64.tar.gz"
      sha256 "ad5ac842e9ffb9e990250f5f8e3cf1254c708bb44cb9d0a42e002fe0c1d3713c"
    end
    on_intel do
      url "https://github.com/umpty/canary/releases/download/v0.1.1/canary-v0.1.1-macos-x86_64.tar.gz"
      sha256 "856ce2ee132108ea02ef15e87100cb54445ae1547155ef89c7e7496497c8ad6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/canary/releases/download/v0.1.1/canary-v0.1.1-linux-aarch64.tar.gz"
      sha256 "6cf1bb381b70884340c0d43b514af68d36ebc3da0b9a877423b491e9177bab04"
    end
    on_intel do
      url "https://github.com/umpty/canary/releases/download/v0.1.1/canary-v0.1.1-linux-x86_64.tar.gz"
      sha256 "3832f4cb92091091b8eba4570cb65aaac1919df846d78fc93f05473474e4e25d"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
  end

  test do
    system bin/"canary", "--version"
  end
end
