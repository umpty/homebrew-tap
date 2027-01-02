class Personsweep < Formula
  desc "Finds personal data in logs, dumps, archives and repositories, always masked"
  homepage "https://github.com/umpty/personsweep"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/personsweep-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b08016aa6b0b138d74b8d828d835de0d7911b81dc91d802670bbef17f1680313"
    sha256 cellar: :any_skip_relocation, big_sur: "5b7d7fd2b27f50524e60d244edae987bc7b46d2561758bd21d41e6b5580b2c4c"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/personsweep/releases/download/v0.1.0/personsweep-v0.1.0-macos-aarch64.tar.gz"
      sha256 "d6ae23a98d4bb5dbd0d2163e8332e9ac69514cb154625ffad0649daac72cbcc6"
    end
    on_intel do
      url "https://github.com/umpty/personsweep/releases/download/v0.1.0/personsweep-v0.1.0-macos-x86_64.tar.gz"
      sha256 "f6ca44067d24c2952c55926bc359c03665b0dbb2e90033ef2108343463656719"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/personsweep/releases/download/v0.1.0/personsweep-v0.1.0-linux-aarch64.tar.gz"
      sha256 "f7538f146d1b12e4371b50c3d4c2518192ab0809d7f5bd872dcb07fb47afd3a8"
    end
    on_intel do
      url "https://github.com/umpty/personsweep/releases/download/v0.1.0/personsweep-v0.1.0-linux-x86_64.tar.gz"
      sha256 "46197908979645817187f026980f2ea5f8f6712ae7167b48df9213c387bb46a9"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"personsweep", "--version"
  end
end
