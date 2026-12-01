class Sprat < Formula
  desc "Product manager for every Claude Code agent on your machine"
  homepage "https://sprat.dev"
  version "0.4.10"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sprathq/sprat-releases/releases/download/v0.4.10/sprat-0.4.10-macos-arm64.tar.gz"
      sha256 "ee8e269a08ad470d988d2ffeee00ba9679e633533610206c7522ea44d451ac27"
    end
    on_intel do
      url "https://github.com/sprathq/sprat-releases/releases/download/v0.4.10/sprat-0.4.10-macos-x86_64.tar.gz"
      sha256 "b6f7e734bc54f8e4c7de701a28b3bade425482f014c5ae40a1bee0ef279945cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sprathq/sprat-releases/releases/download/v0.4.10/sprat-0.4.10-linux-arm64.tar.gz"
      sha256 "4426149e2347e214830b013aad5c3c310c2768a93745ce3c17967749c5d06b2e"
    end
    on_intel do
      url "https://github.com/sprathq/sprat-releases/releases/download/v0.4.10/sprat-0.4.10-linux-x86_64.tar.gz"
      sha256 "f15da45141217e38f51f2b9664e99d964125c9adbcc07f4ed943861c6cf8f98b"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/sprat"
  end

  def caveats
    <<~EOS
      Sprat supervises Claude Code sessions; install Claude Code first.
        sprat                 open the board
        sprat serve           run Sprat in the background
        sprat install-agent   start it at login (macOS)
    EOS
  end

  test do
    assert_match "usage: sprat", shell_output("#{bin}/sprat help 2>&1", 1)
  end
end
