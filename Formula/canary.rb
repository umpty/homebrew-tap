class Canary < Formula
  desc "Reports its version and system, to prove that umpty programs install and update"
  homepage "https://github.com/umpty/canary"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/umpty/canary/releases/download/v0.1.0/canary-v0.1.0-macos-aarch64.tar.gz"
      sha256 "d4eabad010bdbac69750b88977ffe24418f499135c6335a61a182e3c2486a339"
    end
    on_intel do
      url "https://github.com/umpty/canary/releases/download/v0.1.0/canary-v0.1.0-macos-x86_64.tar.gz"
      sha256 "6f53b7efa8ad2826b7798951390ba3a5407663f551b91605e8eb9880d42f5383"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/canary/releases/download/v0.1.0/canary-v0.1.0-linux-aarch64.tar.gz"
      sha256 "674d1aa8da242e96edbdc141c37d702d598cca4a516320d44b572936a791e6bc"
    end
    on_intel do
      url "https://github.com/umpty/canary/releases/download/v0.1.0/canary-v0.1.0-linux-x86_64.tar.gz"
      sha256 "557f38392160d4a70353f3557daff81a4d35dc16d5c07024e0a0791266de90b0"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
  end

  test do
    system bin/"canary", "--version"
  end
end
