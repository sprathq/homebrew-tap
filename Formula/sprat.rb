class Sprat < Formula
  desc "Product manager for every Claude Code agent on your machine"
  homepage "https://sprat.dev"
  version "0.4.9"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sprathq/sprat-releases/releases/download/v0.4.9/sprat-0.4.9-macos-arm64.tar.gz"
      sha256 "52183a6884d52da35795cecf4b997e6796f0d57c867dec2b5142e6e8463250c3"
    end
    on_intel do
      url "https://github.com/sprathq/sprat-releases/releases/download/v0.4.9/sprat-0.4.9-macos-x86_64.tar.gz"
      sha256 "20dd73a625611b3e9ae7dcda6cfc9ae844be9bd2b9039faee7e8b379032603f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sprathq/sprat-releases/releases/download/v0.4.9/sprat-0.4.9-linux-arm64.tar.gz"
      sha256 "68eb8c98ba006336aaf8814e898d81e84e39d6264e39d1773b7bd46a76be95f4"
    end
    on_intel do
      url "https://github.com/sprathq/sprat-releases/releases/download/v0.4.9/sprat-0.4.9-linux-x86_64.tar.gz"
      sha256 "3cc8f3777d8af54dfa75fe6dccb834dd4a229b2f177e21249a02d60d959a5fe5"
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
