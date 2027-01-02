class Clockslip < Formula
  desc "Shows when cron jobs, systemd timers, Kubernetes CronJobs and GitHub workflows really run next, and warns about the runs that surprise"
  homepage "https://github.com/umpty/clockslip"
  version "0.1.0"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/umpty/homebrew-tap/releases/download/clockslip-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d2d577d6aac6a9ab67349db92ca2e8bfa37d0c7aed4214d5aec8b2eac5d5b77b"
    sha256 cellar: :any_skip_relocation, big_sur: "eb07698748eddb5035387b59c4fdd2ebd884a6ab60d61d83824be942ff07b0e5"
  end

  on_macos do
    on_arm do
      url "https://github.com/umpty/clockslip/releases/download/v0.1.0/clockslip-v0.1.0-macos-aarch64.tar.gz"
      sha256 "e1c8681ebe05c09e3864b917360838d30773a60bc324412d5f9a0d78b0bad8ef"
    end
    on_intel do
      url "https://github.com/umpty/clockslip/releases/download/v0.1.0/clockslip-v0.1.0-macos-x86_64.tar.gz"
      sha256 "e40e5597b542af9cfb683123dc3edbcfe2fb94529eeff65ca361eaec47627db6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpty/clockslip/releases/download/v0.1.0/clockslip-v0.1.0-linux-aarch64.tar.gz"
      sha256 "209258da1b3cd9a12de7e3965fd2c1587e7cf5e7c31990e4407aa34ebac62acd"
    end
    on_intel do
      url "https://github.com/umpty/clockslip/releases/download/v0.1.0/clockslip-v0.1.0-linux-x86_64.tar.gz"
      sha256 "0786b7ad2a05acd8e9af5e2b20930bb4bd190109507acbad140e0b61bea76f9e"
    end
  end

  def install
    bin.install Dir["*"].select { |file| File.file?(file) && File.executable?(file) }
    prefix.install "NOTICES" if File.exist?("NOTICES")
  end

  test do
    system bin/"clockslip", "--version"
  end
end
