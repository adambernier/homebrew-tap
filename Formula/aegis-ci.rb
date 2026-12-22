class AegisCi < Formula
  desc "Fast single-binary Rust security scanner for AI-era threats and 1-day CVEs"
  homepage "https://github.com/adambernier/aegis-ci"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.10.0/aegis-ci-aarch64-apple-darwin.tar.gz"
      sha256 "73d4c35088ce5e5c69e3f8e494f6462af9ed0ec2dde3a764840ad6f70a2a195d"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.10.0/aegis-ci-x86_64-apple-darwin.tar.gz"
      sha256 "34c8042e0d08a488da827d2b6b73014078207d0560cbaca1933e485e28be5469"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.10.0/aegis-ci-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b9c5a02f88f74cce5fb6a8b8ad2edf69bf900462b99da5ed4562fbb7f6ed5fcd"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.10.0/aegis-ci-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5045a6af16cb3f347ea2e73c6fc0ddedb07a428f4cc0c12e9a6dcc36a9cbdbb4"
    end
  end

  def install
    bin.install "aegis-ci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aegis-ci --version")
  end
end
