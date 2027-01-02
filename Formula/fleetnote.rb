class Fleetnote < Formula
  desc "One page about all your servers, read over SSH without installing anything on them"
  homepage "https://github.com/umpty/fleetnote"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/fleetnote-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f6ebe32d6698c424eb570ac3eb0f7f06a5548892250e1ac35a226146380c1ba7"
    sha256 cellar: :any_skip_relocation, big_sur: "cf352ff9ae5b395eb81e13d1b745a7277df8aab7b1172e18bd5e73103ae8d303"
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/umpty/fleetnote/releases/download/v0.1.0/fleetnote-v0.1.0-macos-aarch64.tar.gz"
      sha256 "c8c882d3992edf117e7509b28f6274634db9ed397fda456b6c84fd68894a6e6e"
    end
    on_intel do
      url "https://github.com/umpty/fleetnote/releases/download/v0.1.0/fleetnote-v0.1.0-macos-x86_64.tar.gz"
      sha256 "bfbecb67a481e86aba0afd9816fe056ac30867d70bd4d6b8a232ef0b3ab213d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/fleetnote/releases/download/v0.1.0/fleetnote-v0.1.0-linux-aarch64.tar.gz"
      sha256 "684e2b658f3f5b12720960666f6072ccae88efae5331f9bdc46f3eee8b630dd1"
    end
    on_intel do
      url "https://github.com/umpty/fleetnote/releases/download/v0.1.0/fleetnote-v0.1.0-linux-x86_64.tar.gz"
      sha256 "c1ffefcd3e88f6c93e50957548d9e88a7eb973025522951284e1562e95967ed5"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"fleetnote", "--version"
  end
end
