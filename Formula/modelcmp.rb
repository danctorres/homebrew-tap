class Modelcmp < Formula
  desc "Pick the AI model for each agent, by benchmarks and price"
  homepage "https://github.com/danctorres/modelcmp"
  license "MIT"

  base = "https://github.com/danctorres/modelcmp/releases/download/v0.6.0/modelcmp"
  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin-v0.6.0.tar.gz"
      sha256 "84a0d0d91779e36acb4c4d3ded42a0c9a2a277462643eadaa4c03e4d4b0b026f"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin-v0.6.0.tar.gz"
      sha256 "e4e98021788dd07407ce3656fa364d394133fb4783b26b272013cd923e46e90e"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-musl-v0.6.0.tar.gz"
      sha256 "ba178603b507301f211f604ee19ef028e53dd1f44854532ec7b46f46b085cc2b"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-musl-v0.6.0.tar.gz"
      sha256 "d34bb72f03b227c81f7dd22131f198c8680b2a295986c84c0e58a0bfda6d4cd4"
    end
  end

  def install
    bin.install "modelcmp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/modelcmp --version")
  end
end
