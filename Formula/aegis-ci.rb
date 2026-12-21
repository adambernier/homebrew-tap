class AegisCi < Formula
  desc "Fast single-binary Rust security scanner for AI-era threats and 1-day CVEs"
  homepage "https://github.com/adambernier/aegis-ci"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.1/aegis-ci-aarch64-apple-darwin.tar.gz"
      sha256 "d11b5f97ddb78f1fe96704f32a8b7c107a427b42c8b8fcd86f208e7e9159fce7"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.1/aegis-ci-x86_64-apple-darwin.tar.gz"
      sha256 "2377406bd90c2d828ccba9675d16c8cf1ad6dfd2543d156ab895990323b0945a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.1/aegis-ci-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "05dcaa795f6258bbc6ffa91668fa6030a27a59f1db303f8beec322a30b5b1190"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.1/aegis-ci-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "60c1e865bef274ed197957a6e72306ebfd9e1fbdaf2afe015dd28db7319af88a"
    end
  end

  def install
    bin.install "aegis-ci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aegis-ci --version")
  end
end
