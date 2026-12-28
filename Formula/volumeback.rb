class Volumeback < Formula
  desc "Updates a Docker Compose application and brings back the old version with its data when the new one fails"
  homepage "https://github.com/umpty/volumeback"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/umpty/volumeback/releases/download/v0.1.0/volumeback-v0.1.0-macos-aarch64.tar.gz"
      sha256 "993531109bd609ff414c5245c36fa2d1f9be4389bfb4941f99984797ebb09e9f"
    end
    on_intel do
      url "https://github.com/umpty/volumeback/releases/download/v0.1.0/volumeback-v0.1.0-macos-x86_64.tar.gz"
      sha256 "d6e89d600075343fbf884d37333f0788545992a1ae5af7c516a732c845b68920"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/volumeback/releases/download/v0.1.0/volumeback-v0.1.0-linux-aarch64.tar.gz"
      sha256 "065fa98858b01aa8b40ab1b62c54e8269e96ccffaa185b68a8e82d97e6d10dc6"
    end
    on_intel do
      url "https://github.com/umpty/volumeback/releases/download/v0.1.0/volumeback-v0.1.0-linux-x86_64.tar.gz"
      sha256 "ea463dbf3b05a304dfeb990b73c081d20d48cb69334f979094a1819b59d9e563"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"volumeback", "--version"
  end
end
