class Lasa < Formula
  desc "Scoped read-only local attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.14.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.14.0/lasa-0.14.0-linux-amd64.tar.gz"
      sha256 "4a2c20314266ac77a9e774c53c56a96e333abf52f86549408a35ec93811b8fd6"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.14.0/lasa-0.14.0-linux-arm64.tar.gz"
      sha256 "94d7c3dc68f5ff39bdebe45e6c4375b813853947b76010d3fae4af74c64a1d42"
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.14.0/lasa-0.14.0-darwin-arm64.tar.gz"
      sha256 "349bfdb4c98ba03cfb8a5c8e5e7b3d7fb48259f832c308513cabbd4ce8b037b5"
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
