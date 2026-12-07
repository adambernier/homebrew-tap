class AegisCi < Formula
  desc "Fast single-binary Rust security scanner for AI-era threats and 1-day CVEs"
  homepage "https://github.com/adambernier/aegis-ci"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.5.1/aegis-ci-aarch64-apple-darwin.tar.gz"
      sha256 "77a70124df6eb1f93768c939d7d6758f296b05764a9e5b63d52b53363653fb8e"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.5.1/aegis-ci-x86_64-apple-darwin.tar.gz"
      sha256 "7fa5e30814d6ad817ed2c22b9d0ce1033ccdd6e726b2f7666980c07c6dc8e2a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.5.1/aegis-ci-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eba719a15412658d2a568268b769a87332051fc1da5bdbe2b8054b455b82147e"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.5.1/aegis-ci-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3fb40e12752f81a46cf4ab44dc35c4ff0780b0e6fdaf4d57565d2dc9b0de2fa4"
    end
  end

  def install
    bin.install "aegis-ci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aegis-ci --version")
  end
end
