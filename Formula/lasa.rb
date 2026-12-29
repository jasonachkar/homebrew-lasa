class Lasa < Formula
  desc "Scoped read-only local attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.13.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.13.0/lasa-0.13.0-linux-amd64.tar.gz"
      sha256 "309491fc1bbb2cda7a5d21231febf186e27d20bf94b6693b469142b07a85da61"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.13.0/lasa-0.13.0-linux-arm64.tar.gz"
      sha256 "e82f7a7a42c1a56dbe255b3e810aa69300002fc52d6af81ae35c64970b781153"
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.13.0/lasa-0.13.0-darwin-arm64.tar.gz"
      sha256 "90076aec8d64c0816b1b87d443dabb901c069c95bb82103052161c7421c70f1b"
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
