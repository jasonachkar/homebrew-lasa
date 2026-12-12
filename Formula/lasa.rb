class Lasa < Formula
  desc "Scoped read-only Linux attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.5.0"
  license "MIT"
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.5.0/lasa-0.5.0-linux-amd64.tar.gz"
      sha256 "3670b1b24715ea29ecd2f959da1e6768ac3600c545c57ee11c7720416b01026e"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.5.0/lasa-0.5.0-linux-arm64.tar.gz"
      sha256 "a5055d393d3ea74f9714786a2fefb295580a267a4d36ab54e70886af69f3ab23"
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
