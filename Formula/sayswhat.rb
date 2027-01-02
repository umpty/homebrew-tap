class Sayswhat < Formula
  desc "Shows what programs, browsers and phones send to servers, and lets you change it while you develop"
  homepage "https://github.com/umpty/sayswhat"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/sayswhat-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e3546985c3f0c3fc9ad905d9ea2dff122b68f0dd0fae6b84b1e1e4862b8b1cfd"
    sha256 cellar: :any_skip_relocation, big_sur: "67358c856037fad814b0408e9903915441dbc9b002b56ad7d1a28f2a6883155f"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/sayswhat/releases/download/v0.1.0/sayswhat-v0.1.0-macos-aarch64.tar.gz"
      sha256 "be469df88e892e234c252b31be2b7117bdb8a20cd041a902f0a2835f925daabc"
    end
    on_intel do
      url "https://github.com/umpty/sayswhat/releases/download/v0.1.0/sayswhat-v0.1.0-macos-x86_64.tar.gz"
      sha256 "8e4b95c04d37f6c8d94b4de741f7d619b4815cd67f49f1dc42ecd59c0a4faddd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/sayswhat/releases/download/v0.1.0/sayswhat-v0.1.0-linux-aarch64.tar.gz"
      sha256 "e367a2e5a1a71e71d72d67c36b8ec7a2b5db1d10ef1e50f389db16c669a54e52"
    end
    on_intel do
      url "https://github.com/umpty/sayswhat/releases/download/v0.1.0/sayswhat-v0.1.0-linux-x86_64.tar.gz"
      sha256 "9575faa63861eda732a820e9020ae79b26bb924ddc68fc6cce831fdeecdc7ea7"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"sayswhat", "--version"
  end
end
