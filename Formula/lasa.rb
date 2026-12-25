class Lasa < Formula
  desc "Scoped read-only local attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.10.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.10.0/lasa-0.10.0-linux-amd64.tar.gz"
      sha256 "a8f4c754d8dbe6cc77c3f7e88a450ac25a02ad2051b2027ebd1e5ce86520227a"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.10.0/lasa-0.10.0-linux-arm64.tar.gz"
      sha256 "134f6bf90c8d0ff1373d02090d18592c911da8957acd908431a3bd28b619f11e"
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.10.0/lasa-0.10.0-darwin-arm64.tar.gz"
      sha256 "6a87d183e3af06a6faed014c44c92170dbfb8eacb1113e0aa6cb53f9f8ce9be9"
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
