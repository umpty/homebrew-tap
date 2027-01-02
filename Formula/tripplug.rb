class Tripplug < Formula
  desc "Locks or switches off your own computer when an unknown USB device appears or a device you wear as a cord disappears"
  homepage "https://github.com/umpty/tripplug"
  version "0.1.1"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/tripplug-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e5a9fa7d3b9138c70d26497b904b1efe4d61b11a53b86f388b021ae8e612ebea"
    sha256 cellar: :any_skip_relocation, big_sur: "ae63a0315b41ae6c60d9430be4d81298d72254933ef128ac932a4d78084554cb"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/tripplug/releases/download/v0.1.1/tripplug-v0.1.1-macos-aarch64.tar.gz"
      sha256 "7e708ad147bbdf96c796996eb121fa34df2d5486d12a991eda38d40966254a0f"
    end
    on_intel do
      url "https://github.com/umpty/tripplug/releases/download/v0.1.1/tripplug-v0.1.1-macos-x86_64.tar.gz"
      sha256 "19eeac526b1c3705249e64cdd0b044182d9ed3b4640d4eb35e2f91022944714f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/tripplug/releases/download/v0.1.1/tripplug-v0.1.1-linux-aarch64.tar.gz"
      sha256 "14c0ee93889b276ee7098403318a13213bc5a64de2fb5b88503463a61ad7b762"
    end
    on_intel do
      url "https://github.com/umpty/tripplug/releases/download/v0.1.1/tripplug-v0.1.1-linux-x86_64.tar.gz"
      sha256 "3b0182588d12991517990adb5ea44c01c7b797c68c535dd148d6bdebd1084d44"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"tripplug", "--version"
  end
end
