class Treebroom < Formula
  desc "Shows which git worktrees and branches are done, removes them without losing work, and can undo it"
  homepage "https://github.com/umpty/treebroom"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/umpty/treebroom/releases/download/v0.1.0/treebroom-v0.1.0-macos-aarch64.tar.gz"
      sha256 "a9ce1e685fe3a12a17c5d4ae20f5e61882baa37e9536fc75132eb6c37b1efb78"
    end
    on_intel do
      url "https://github.com/umpty/treebroom/releases/download/v0.1.0/treebroom-v0.1.0-macos-x86_64.tar.gz"
      sha256 "608e66d0cf83af0d5fa4c46ff1c2b6180266e0309e1e5d219f52eff001401960"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/treebroom/releases/download/v0.1.0/treebroom-v0.1.0-linux-aarch64.tar.gz"
      sha256 "91c2a3f787020a5fef135016d25beae25747a94ab3d237722d58bd6fb40b0796"
    end
    on_intel do
      url "https://github.com/umpty/treebroom/releases/download/v0.1.0/treebroom-v0.1.0-linux-x86_64.tar.gz"
      sha256 "e81c57d3712d1e20803b6c6320b62ede07584253994f3c0e20b579e9efb26cde"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"treebroom", "--version"
  end
end
