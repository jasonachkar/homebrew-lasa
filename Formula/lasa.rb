class Lasa < Formula
  desc "Scoped read-only Linux attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.7.0"
  license "MIT"
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.7.0/lasa-0.7.0-linux-amd64.tar.gz"
      sha256 "a21749d138a8cb8763eae9ba8e7b7e8ebea9b1b1ad297a4059f84b3b3ef7cbbf"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.7.0/lasa-0.7.0-linux-arm64.tar.gz"
      sha256 "6a88bc7cc311ba4190dc3799053565b53d0feb3c205274ba3ba00442e1a9b7f5"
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
