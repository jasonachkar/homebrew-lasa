class Lasa < Formula
  desc "Scoped read-only local attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.14.1"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.14.1/lasa-0.14.1-linux-amd64.tar.gz"
      sha256 "7f2384776522d32759d1d7d7d273870d4d2e7d8829d5836c1e75ad69cb28e9d1"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.14.1/lasa-0.14.1-linux-arm64.tar.gz"
      sha256 "c326796d5af5396501c8e4be9cf539dcc5d1b90498fd720d7c82f50ace25d6bf"
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.14.1/lasa-0.14.1-darwin-arm64.tar.gz"
      sha256 "8b3bd392f716e1e89e56027beb1b60c5ed62bd37f689fd05dda649530c76fc3d"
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
