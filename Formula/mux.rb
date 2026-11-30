class Mux < Formula
  desc "TUI tool for browsing and managing tmux sessions"
  homepage "https://github.com/stillmake/mux"
  license "MIT"
  depends_on "tmux"
  version "0.2.4"

  on_macos do
    on_arm do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_darwin_arm64.tar.gz"
      sha256 "fe75cbb2a14abf7c2ced2a1e68b78a382fe2e98e6ac3ec04a194cee891824899"
    end
    on_intel do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_darwin_amd64.tar.gz"
      sha256 "deb2668fc0c0194392193fd7a3e181d72d3b6b4af98a3ef8e722df18c835fe5e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_linux_arm64.tar.gz"
      sha256 "7d8b151f18749063f496cdf6188fdb0eae92791190b2ec629612adc45548b0d4"
    end
    on_intel do
      url "https://github.com/stillmake/mux/releases/download/v#{version}/mux_#{version}_linux_amd64.tar.gz"
      sha256 "b6ffce90d0557097cd75f1caa0346a77039aa4b1bb4ba04ecb833d01fcc8f838"
    end
  end

  def install
    bin.install "mux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mux --version")
  end
end
