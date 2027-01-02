class Histsecret < Formula
  desc "Finds passwords, tokens and keys in the history of shells and other programs, removes them safely and keeps new ones out"
  homepage "https://github.com/umpty/histsecret"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/histsecret-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "5698d1288dac1a189879e61f9360b34bc21cdc493deaf185de1575956d2bc4fc"
    sha256 cellar: :any_skip_relocation, big_sur: "5d6dfa421e7dcdb4ac055bec9356aae5a9da23920fe12acc37944c514abdd239"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/histsecret/releases/download/v0.1.0/histsecret-v0.1.0-macos-aarch64.tar.gz"
      sha256 "30d8dd2bcf61e3ab6ea6c3628a1f1969a3a2798cc5d7ad7994eb9678a39b0bb9"
    end
    on_intel do
      url "https://github.com/umpty/histsecret/releases/download/v0.1.0/histsecret-v0.1.0-macos-x86_64.tar.gz"
      sha256 "62fa3e016c7c41b568f9315f9be716cd1428b35b2a663013371d38bc5a87da8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/histsecret/releases/download/v0.1.0/histsecret-v0.1.0-linux-aarch64.tar.gz"
      sha256 "dd971e36fc4ab7fabb8f73262db00f86d52b8b280420273fe4e1ca9b8976995a"
    end
    on_intel do
      url "https://github.com/umpty/histsecret/releases/download/v0.1.0/histsecret-v0.1.0-linux-x86_64.tar.gz"
      sha256 "8910e0177d64e64e607afd2eff1ede5a8729cad7300a268f123ad61f6a7eeeb3"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"histsecret", "--version"
  end
end
