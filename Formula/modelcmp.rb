class Modelcmp < Formula
  desc "Pick the AI model for each agent, by benchmarks and price"
  homepage "https://github.com/danctorres/modelcmp"
  license "MIT"

  base = "https://github.com/danctorres/modelcmp/releases/download/v0.8.0/modelcmp"
  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin-v0.8.0.tar.gz"
      sha256 "6bea58d61173a4ad09f5ea56060885d1c30aa362924b2467cc2e2c64003fe707"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin-v0.8.0.tar.gz"
      sha256 "6662afed6f4f23eb5343b8a4dc3d1e6a7340073aebdada55aa0574a902245d80"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-musl-v0.8.0.tar.gz"
      sha256 "2ed128ab1a3132cf4b08375e87c9dce3b5e214a0c8d12ad9811570f861d1f384"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-musl-v0.8.0.tar.gz"
      sha256 "7b5c01dacfb6e97335eb01790e1c40d5efbe4a10430d5a14dca9930d191fcdc9"
    end
  end

  def install
    bin.install "modelcmp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/modelcmp --version")
  end
end
