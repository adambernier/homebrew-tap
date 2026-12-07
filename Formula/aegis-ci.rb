class AegisCi < Formula
  desc "Fast single-binary Rust security scanner for AI-era threats and 1-day CVEs"
  homepage "https://github.com/adambernier/aegis-ci"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.6.0/aegis-ci-aarch64-apple-darwin.tar.gz"
      sha256 "43ecf619033324e5afea5518f39759089bade36345dd039f9028affd82892459"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.6.0/aegis-ci-x86_64-apple-darwin.tar.gz"
      sha256 "6e4629ed1a21fd087b33838c39846636ea06ca37fd765fd7c027b4538f19a0f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.6.0/aegis-ci-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c116236e6a0dac17463dd81af06760852ca5235bc20439ba065ee6342731a567"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.6.0/aegis-ci-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7159b891c0092c5132b6d74dfdcba4357d555c428e0a82b7eba900920a46a054"
    end
  end

  def install
    bin.install "aegis-ci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aegis-ci --version")
  end
end
