class Layerdust < Formula
  desc "Explains what takes the disk space of Docker and removes only what is certainly not needed"
  homepage "https://github.com/umpty/layerdust"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/umpty/layerdust/releases/download/v0.1.0/layerdust-v0.1.0-macos-aarch64.tar.gz"
      sha256 "fcb63abea7cfeeb803ae7d9e754712e8dc54a3ad116fc5c8907b3450da1ae56b"
    end
    on_intel do
      url "https://github.com/umpty/layerdust/releases/download/v0.1.0/layerdust-v0.1.0-macos-x86_64.tar.gz"
      sha256 "2a616787afcb7a0e83df80f5104dd8739dd0544b4aebe82482c7b2bb10663150"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/layerdust/releases/download/v0.1.0/layerdust-v0.1.0-linux-aarch64.tar.gz"
      sha256 "f2cb2e6de35a3c8aa9cef91620f3445b89875829bd9ab49f4cca29b27e7b2cf4"
    end
    on_intel do
      url "https://github.com/umpty/layerdust/releases/download/v0.1.0/layerdust-v0.1.0-linux-x86_64.tar.gz"
      sha256 "cd9dc80686c8ab49bc4bf064852881d09b4f8aa3619f61509c284d8e12862462"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"layerdust", "--version"
  end
end
