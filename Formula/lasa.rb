class Lasa < Formula
  desc "Scoped read-only local attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.12.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.12.0/lasa-0.12.0-linux-amd64.tar.gz"
      sha256 "ff9b61fac53a7c2fc24c8b6d3e5c51d6c8ed8b8cd11a56d6c3710e51399fb5d7"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.12.0/lasa-0.12.0-linux-arm64.tar.gz"
      sha256 "a8a0def679a32a164aca4cc8e9bcc462f745ad7ca861e94e83efd694bccad5c6"
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.12.0/lasa-0.12.0-darwin-arm64.tar.gz"
      sha256 "1b79d2e434a0111081ec76838bedfd6cc6972fe7bcc73f7a781a8087f0bd0490"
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
