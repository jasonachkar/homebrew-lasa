class Lasa < Formula
  desc "Scoped read-only Linux attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.6.0"
  license "MIT"
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.6.0/lasa-0.6.0-linux-amd64.tar.gz"
      sha256 "85b4cd63b70741351e213c462e9bf33efec291912a9eff8eb75ccde899dcde26"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.6.0/lasa-0.6.0-linux-arm64.tar.gz"
      sha256 "12d8ce235bc338d1df2aa7cc361b94af5178f0aa9cd51c83999ec1bf90a1086e"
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
