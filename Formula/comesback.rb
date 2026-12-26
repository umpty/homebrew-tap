class Comesback < Formula
  desc "Proves that a restic, BorgBackup, Kopia or tar backup can be restored, by restoring it and checking the result"
  homepage "https://github.com/umpty/comesback"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/umpty/comesback/releases/download/v0.1.0/comesback-v0.1.0-macos-aarch64.tar.gz"
      sha256 "baf81956c316f0b120445e192f7fbc776cb65b0330f5cbd01192b558491ccd1a"
    end
    on_intel do
      url "https://github.com/umpty/comesback/releases/download/v0.1.0/comesback-v0.1.0-macos-x86_64.tar.gz"
      sha256 "aa1ad157176f9f3558f7c180bcdbc62f8592c6b78dc18bf5ca735dec4e74b54d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/comesback/releases/download/v0.1.0/comesback-v0.1.0-linux-aarch64.tar.gz"
      sha256 "66b9850e5c5a7edf401df75ab9a0167ad193c18c43c45c14933b097f46b4def4"
    end
    on_intel do
      url "https://github.com/umpty/comesback/releases/download/v0.1.0/comesback-v0.1.0-linux-x86_64.tar.gz"
      sha256 "87c1b28cf9ca47a712f18827f44c1a8a724a0972b95bb1bfb1576155bfd2622a"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"comesback", "--version"
  end
end
