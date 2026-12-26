class Modelcmp < Formula
  desc "Pick the AI model for each agent, by benchmarks and price"
  homepage "https://github.com/danctorres/modelcmp"
  license "MIT"

  base = "https://github.com/danctorres/modelcmp/releases/download/v0.7.0/modelcmp"
  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin-v0.7.0.tar.gz"
      sha256 "b7f023abe39a73eda8531745a288c05ef003efd34b5349760ee8ab4474f6bfc3"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin-v0.7.0.tar.gz"
      sha256 "3d11f9aa13bbc94e068dc29f1f35acb02c976bd2a3284764869c13e6e4bbfa93"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-musl-v0.7.0.tar.gz"
      sha256 "bba1080cad1d1c13b98252060abe2893819d131153dab6ca1e86c4670002f60e"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-musl-v0.7.0.tar.gz"
      sha256 "36e8a78108428e493d64c82f43339eced9aa9b8228b6b782a3b051b91bf32d6a"
    end
  end

  def install
    bin.install "modelcmp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/modelcmp --version")
  end
end
