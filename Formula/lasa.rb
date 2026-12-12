class Lasa < Formula
  desc "Scoped read-only Linux attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.4.0"
  license "MIT"
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.4.0/lasa-0.4.0-linux-amd64.tar.gz"
      sha256 "0106afb83bfe3cdcb13ae396be2bf44cb1c64e77711c50669f0341817a263cf2"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.4.0/lasa-0.4.0-linux-arm64.tar.gz"
      sha256 "05738f71c0527be9dc42f32b29644e3cbf671062805f52c0460fda9fc0f35d2d"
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
