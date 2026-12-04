class Mux < Formula
  desc "TUI tool for browsing and managing tmux sessions"
  homepage "https://github.com/stillmake/mux"
  license "MIT"
  depends_on "tmux"
  version "0.2.7"

  on_macos do
    on_arm do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_darwin_arm64.tar.gz"
      sha256 "eb96797d3601e39ed093de23a9fcabd7c21ae5744946d20b61b2854eb82067cc"
    end
    on_intel do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_darwin_amd64.tar.gz"
      sha256 "2b0bcdb13703f3b95b64b33bd25d7f59702f1e2239f5dc3c0ed5232ef06997e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_linux_arm64.tar.gz"
      sha256 "f10d611148faf202038e03b3ca718e3ce6f8185744aff9e88a505309357dd8ce"
    end
    on_intel do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_linux_amd64.tar.gz"
      sha256 "d35116d8aaa3778557e636524a1d0b8a5e87ed7908c7a14af1d2a0d5a56a6985"
    end
  end

  def install
    bin.install "mux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mux --version")
  end
end
