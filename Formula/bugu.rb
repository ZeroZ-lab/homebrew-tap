class Bugu < Formula
  desc "Run scripts and AI command-line tools on a schedule"
  homepage "https://github.com/ZeroZ-lab/bugu"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ZeroZ-lab/bugu/releases/download/v0.5.0/bugu-0.5.0-darwin-arm64.tar.gz"
      sha256 "0903cdb7c441f56f85b60a51dc412a1b7d0d445622fd5a369e01a47773679f86"
    end
    on_intel do
      url "https://github.com/ZeroZ-lab/bugu/releases/download/v0.5.0/bugu-0.5.0-darwin-amd64.tar.gz"
      sha256 "6e25cccb91bf1af02f9012b4c79de17eab3d4de280a63b494f28f98c4e3a91f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ZeroZ-lab/bugu/releases/download/v0.5.0/bugu-0.5.0-linux-arm64.tar.gz"
      sha256 "d71de6e2ef43dbb635e0133557478cf447fbab70fe1943415967f084b47925a9"
    end
    on_intel do
      url "https://github.com/ZeroZ-lab/bugu/releases/download/v0.5.0/bugu-0.5.0-linux-amd64.tar.gz"
      sha256 "e95ad97d9d6440d220a48aa8ff0c09b7654bb80be7e8d73f34177af621f2cb0c"
    end
  end

  def install
    bin.install "bugu"
  end

  def caveats
    <<~EOS
      Install the daemon as a background service (launchd on macOS, a systemd user service on Linux):
        bugu daemon install
      On a Linux server, keep it running without a login session:
        loginctl enable-linger $USER
      This build has no desktop app. On a Mac, the app is attached to each GitHub release.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bugu version")
  end
end
