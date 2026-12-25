class Lasa < Formula
  desc "Scoped read-only local attack surface analyzer"
  homepage "https://github.com/jasonachkar/lasa"
  version "0.11.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.11.0/lasa-0.11.0-linux-amd64.tar.gz"
      sha256 "aadd8829f1f2a82709ca4b17b6f4920e06a7333045461a729cb70f2b48452923"
    end
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.11.0/lasa-0.11.0-linux-arm64.tar.gz"
      sha256 "9ec3ada20c99226051ba21cb50855e0aaff0a270e2f82f714ea9e0c44b3c7101"
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/jasonachkar/lasa/releases/download/v0.11.0/lasa-0.11.0-darwin-arm64.tar.gz"
      sha256 "7c640c7d9221134d54ad8353aee89eefaa8fe0f65a85f3ed4156db27e2881c5b"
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
