class Diskgrew < Formula
  desc "Shows what grew on a disk since last week, also on the first run"
  homepage "https://github.com/umpty/diskgrew"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/diskgrew-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "13343c4d2744d09a5509dabea557e0eba037374dbfb78ee326625185267cf707"
    sha256 cellar: :any_skip_relocation, big_sur: "389a49c08e453986d467ae56e426b8392b837cd5cae5ea0de552ef2aba3cfea6"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/diskgrew/releases/download/v0.1.0/diskgrew-v0.1.0-macos-aarch64.tar.gz"
      sha256 "663d6636d2fb09d9a3eff3afd271979c7fd0dc2295dc616f1faecfc118e79cd5"
    end
    on_intel do
      url "https://github.com/umpty/diskgrew/releases/download/v0.1.0/diskgrew-v0.1.0-macos-x86_64.tar.gz"
      sha256 "41995a1a47db72c03aad6b5612f0789445c301c9f9570dcc1f179779845c5510"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/diskgrew/releases/download/v0.1.0/diskgrew-v0.1.0-linux-aarch64.tar.gz"
      sha256 "d747ff0a3662553db45826ee705eddd80a659c1893a6987e45561320d3ed99a6"
    end
    on_intel do
      url "https://github.com/umpty/diskgrew/releases/download/v0.1.0/diskgrew-v0.1.0-linux-x86_64.tar.gz"
      sha256 "a9e999a96bbfc044977ae9f29b72c01f775b58b04801a2322933d67e659b9b26"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"diskgrew", "--version"
  end
end
