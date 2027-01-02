class Volumeback < Formula
  desc "Updates a Docker Compose application and brings back the old version with its data when the new one fails"
  homepage "https://github.com/umpty/volumeback"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/volumeback-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "939d004b8c87c96f974872b16fae03677eb17d83380a195ca8bca2425b920c86"
    sha256 cellar: :any_skip_relocation, big_sur: "4bdbb0154455f4fab17da1405765198c5d77303b8dcdbe2e4c24413adf5c678b"
  end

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
