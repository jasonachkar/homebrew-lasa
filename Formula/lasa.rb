class Lasa < Formula
  desc "Scoped read-only local attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.9.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.9.0/lasa-0.9.0-linux-amd64.tar.gz"
      sha256 "853bd2b6f0d6f2844f68ceebc9a2098b69216b01cf1d28467fd34fe600ead65e"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.9.0/lasa-0.9.0-linux-arm64.tar.gz"
      sha256 "174f0acf662a506b56a0156b1f5f56cded6d7fbad6a6b8e88fbbb4bbc7e4f738"
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.9.0/lasa-0.9.0-darwin-arm64.tar.gz"
      sha256 "a0cf6a995ef38787c73ed5a17956a982311bcb7cc82978b93261f3bd805049df"
    end
    on_intel do
      odie "LASA does not ship an Intel macOS build (out of Apple's own support window); see docs/maintainer/macos-completion-ledger.md."
    end
  end

  def install
    bin.install "bin/lasa"
    man1.install "share/man/man1/lasa.1.gz"
    bash_completion.install "share/completions/lasa.bash" => "lasa"
    zsh_completion.install "share/completions/_lasa"
    fish_completion.install "share/completions/lasa.fish"
    doc.install Dir["share/doc/lasa/*"]
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lasa version").strip
    system bin/"lasa", "rules", "list"
  end
end
