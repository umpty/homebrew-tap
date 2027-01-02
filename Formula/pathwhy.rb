class Pathwhy < Formula
  desc "Explains why a user or process can or cannot read, write, execute, create or delete a path"
  homepage "https://github.com/umpty/pathwhy"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/pathwhy-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "066a7664d1143ed057c4d761b0d47a453fb1f955e1f727ef4a7edabff39695dc"
    sha256 cellar: :any_skip_relocation, big_sur: "d16f16b6ae942fc9d561769d60ec8271433e544afe8189cbbc162c401c197fcb"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/pathwhy/releases/download/v0.1.0/pathwhy-v0.1.0-macos-aarch64.tar.gz"
      sha256 "c22ff9f74439c54a06d59aa1d88ca21d7c7ca330ceeafe8b8736ee4c4ba0ce39"
    end
    on_intel do
      url "https://github.com/umpty/pathwhy/releases/download/v0.1.0/pathwhy-v0.1.0-macos-x86_64.tar.gz"
      sha256 "90581b20e48620080b62a487e45c5bd528e5caa44d5415a41c031f9b24db3eba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/pathwhy/releases/download/v0.1.0/pathwhy-v0.1.0-linux-aarch64.tar.gz"
      sha256 "e561eb8e4ba41fea10f1218dc9746cd285a3588b1ee8dc9e4f3bf133e0be5f90"
    end
    on_intel do
      url "https://github.com/umpty/pathwhy/releases/download/v0.1.0/pathwhy-v0.1.0-linux-x86_64.tar.gz"
      sha256 "005eb36465848cb9e270b2278a84e5f2a61fe8e5244489cb98ff088541b429e6"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"pathwhy", "--version"
  end
end
