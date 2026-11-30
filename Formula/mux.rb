class Mux < Formula
  desc "TUI tool for browsing and managing tmux sessions"
  homepage "https://github.com/stillmake/mux"
  license "MIT"
  depends_on "tmux"
  version "0.2.3"

  on_macos do
    on_arm do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_darwin_arm64.tar.gz"
      sha256 "d825150cb52fb41204a3998331fe8ee3b4a7bd280e9fe2950208b1a788efc943"
    end
    on_intel do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_darwin_amd64.tar.gz"
      sha256 "ad3c9c6a164c3c1224d137ef3e386d4856882125cd027c1670c623f1a847c163"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_linux_arm64.tar.gz"
      sha256 "a21a94ab9e5eed0b05f154f129ad9ff4296b7b017387d823c5634d2dd9ea7db3"
    end
    on_intel do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_linux_amd64.tar.gz"
      sha256 "c6a328f60332d4f66fb8bf54d7f6007ccb736a1d9e7696f797a683516793d354"
    end
  end

  def install
    bin.install "mux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mux --version")
  end
end
