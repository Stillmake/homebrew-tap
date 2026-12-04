class Mux < Formula
  desc "TUI tool for browsing and managing tmux sessions"
  homepage "https://github.com/stillmake/mux"
  license "MIT"
  depends_on "tmux"
  version "0.2.5"

  on_macos do
    on_arm do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_darwin_arm64.tar.gz"
      sha256 "a781550f38f6ed957968c8b7d7aa0eed4e923ca1a2fd03f509fd37694b458432"
    end
    on_intel do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_darwin_amd64.tar.gz"
      sha256 "91d5207c1cc1db9fc13fd0ff4d67d455342bb7fb3214f81130053b9b0e0ed53d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_linux_arm64.tar.gz"
      sha256 "b0bf9762fb0cd7a1a0e422f60a8e0e186a80a4bcf8b50c3a7124b9d68619958f"
    end
    on_intel do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_linux_amd64.tar.gz"
      sha256 "f354463315e04458906458b8882fa74723fbdcf8b1688256b03b07d65c8e435c"
    end
  end

  def install
    bin.install "mux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mux --version")
  end
end
