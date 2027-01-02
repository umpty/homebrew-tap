class Scopewall < Formula
  desc "Runs a program so that it cannot reach any network address outside an agreed list, and proves that afterwards"
  homepage "https://github.com/umpty/scopewall"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/umpty/scopewall/releases/download/v0.1.0/scopewall-v0.1.0-linux-aarch64.tar.gz"
      sha256 "ef75cd613dabf35085cc1ba2953c921372b820231579f7bb76e31e75fd8eefe4"
    end
    on_intel do
      url "https://github.com/umpty/scopewall/releases/download/v0.1.0/scopewall-v0.1.0-linux-x86_64.tar.gz"
      sha256 "af95fcf4bbbb78ced1ea2ac19cc3a67a301c2d3eadbec260b6bb24cffc17beb5"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"scopewall", "--version"
  end
end
