class Zonewant < Formula
  desc "Compares what every name server of a domain answers with a file of how it should be"
  homepage "https://github.com/umpty/zonewant"
  version "0.1.1"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/zonewant-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "4c01a4909b7125d7c22a578ac9278497eeb77205866bda42e743a6b5fa3f928e"
    sha256 cellar: :any_skip_relocation, big_sur: "adf55f9850e5247d5660e1e163e40156ddec219d6ea4d92aea1f2775c6bd4814"
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/umpty/zonewant/releases/download/v0.1.1/zonewant-v0.1.1-macos-aarch64.tar.gz"
      sha256 "4f6ae6881f7ae25efaaf6e0d2a4f55f166910fd12dfa5b3aac24d131ae98bd4e"
    end
    on_intel do
      url "https://github.com/umpty/zonewant/releases/download/v0.1.1/zonewant-v0.1.1-macos-x86_64.tar.gz"
      sha256 "1cf467e63877920984c214a394b242102809c1449ee57907a5f79d16db2f8043"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/zonewant/releases/download/v0.1.1/zonewant-v0.1.1-linux-aarch64.tar.gz"
      sha256 "cd26af1d2ce7629be3316a6df14f58303b50b2e6dad309ee1ba3363830af6db5"
    end
    on_intel do
      url "https://github.com/umpty/zonewant/releases/download/v0.1.1/zonewant-v0.1.1-linux-x86_64.tar.gz"
      sha256 "8b0dc5baf64fe47dee675667522e722408d1979abd8954978f61862048f01220"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"zonewant", "--version"
  end
end
