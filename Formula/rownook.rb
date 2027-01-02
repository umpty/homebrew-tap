class Rownook < Formula
  desc "Browses, edits and queries MySQL, MariaDB, SQLite and PostgreSQL databases"
  homepage "https://github.com/umpty/rownook"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/rownook-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d927e83d5a38ef490e10e43c7af6d500ecb8577c3ceedacb2147fe96dcfe014e"
    sha256 cellar: :any_skip_relocation, big_sur: "47974b0f6b81e06f470246e204e5dc110276998d3f197141c07a09e0df591556"
  end

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/umpty/rownook/releases/download/v0.1.0/rownook-v0.1.0-macos-aarch64.tar.gz"
      sha256 "071bcbae774c306c1be5da8b78e18d6d4e6319c720bc20b0b6188bbc8944ddee"
    end
    on_intel do
      url "https://github.com/umpty/rownook/releases/download/v0.1.0/rownook-v0.1.0-macos-x86_64.tar.gz"
      sha256 "a71699d991fd85f2ea2c9af1cf00cc2eecf43bcfcf2a336f1e73f69f3b46429c"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"rownook", "--version"
  end
end
