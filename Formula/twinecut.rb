class Twinecut < Formula
  desc "Unpacks zip, rar, 7z, tar and iso archives with a double click, and reads them in a process without rights"
  homepage "https://github.com/umpty/twinecut"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/umpty/twinecut/releases/download/v0.1.0/twinecut-v0.1.0-macos-aarch64.tar.gz"
      sha256 "edc2f9fb72e9fb3723eb605df34696e1dee787192efda654bd69c3ed7cfbd730"
    end
    on_intel do
      url "https://github.com/umpty/twinecut/releases/download/v0.1.0/twinecut-v0.1.0-macos-x86_64.tar.gz"
      sha256 "e12b0ac41502cfdb5fbb4ea2cc6cc8166a5ed07327128b5fff605e700f828ca3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/twinecut/releases/download/v0.1.0/twinecut-v0.1.0-linux-aarch64.tar.gz"
      sha256 "f54561e15a3ee3fe4bb4252c28cafae4e5b0e89504bff17a3a8266eb620c9f06"
    end
    on_intel do
      url "https://github.com/umpty/twinecut/releases/download/v0.1.0/twinecut-v0.1.0-linux-x86_64.tar.gz"
      sha256 "0bd2e83ae24626a09411a8156808403b07704d36f0a0e0d32a676daba1241be4"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"twinecut", "--version"
  end
end
