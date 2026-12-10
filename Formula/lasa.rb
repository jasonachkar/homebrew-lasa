class Lasa < Formula
  desc "Scoped read-only Linux attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.3.0"
  license "MIT"
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.3.0/lasa-0.3.0-linux-amd64.tar.gz"
      sha256 "e800f902c6b0c971b4d9c27c43ae68fa4af5f4fcd88e1d70a2ae8253880b9028"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.3.0/lasa-0.3.0-linux-arm64.tar.gz"
      sha256 "fa1977a675087acc19dc2ee0840aa1222897cf2c5621c54bb20c0785887c24c9"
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
