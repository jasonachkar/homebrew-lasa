class Lasa < Formula
  desc "Scoped read-only Linux attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.8.0"
  license "MIT"
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.8.0/lasa-0.8.0-linux-amd64.tar.gz"
      sha256 "e002029474a87ac208c4016856037892bc5e1e8b1ab2f7b6dd089f8a4aa4fb8a"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.8.0/lasa-0.8.0-linux-arm64.tar.gz"
      sha256 "326245a3ac5f536f2472d928b431c7a3873c59654e59a4f920f159e31e28fc61"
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
