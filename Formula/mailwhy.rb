class Mailwhy < Formula
  desc "Reads one received message and shows why it was not trusted, with the DNS record that fixes it"
  homepage "https://github.com/umpty/mailwhy"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/umpty/mailwhy/releases/download/v0.1.0/mailwhy-v0.1.0-macos-aarch64.tar.gz"
      sha256 "37792692baac62971490f443bfb4f1ee36033829c266beddef27405dbb1592f2"
    end
    on_intel do
      url "https://github.com/umpty/mailwhy/releases/download/v0.1.0/mailwhy-v0.1.0-macos-x86_64.tar.gz"
      sha256 "d0f5e845b57248dda3977ee088c6b34aad49f6fbd9c20e3dadf2260975fddd20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/mailwhy/releases/download/v0.1.0/mailwhy-v0.1.0-linux-aarch64.tar.gz"
      sha256 "069afba19e44f6bfa69677e76e87b3983312a9b673c12469179ce260c25c3ea5"
    end
    on_intel do
      url "https://github.com/umpty/mailwhy/releases/download/v0.1.0/mailwhy-v0.1.0-linux-x86_64.tar.gz"
      sha256 "54a4ab08d53dbe00547e2a31605912d409fce4c046776955d8bf57011b6614d2"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"mailwhy", "--version"
  end
end
