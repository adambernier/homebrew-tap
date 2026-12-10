class AegisCi < Formula
  desc "Fast single-binary Rust security scanner for AI-era threats and 1-day CVEs"
  homepage "https://github.com/adambernier/aegis-ci"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.7.0/aegis-ci-aarch64-apple-darwin.tar.gz"
      sha256 "186244a9a6d8a2e7e309663c268e60dc0bf7224df3b35d3416bf0f76c17c3438"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.7.0/aegis-ci-x86_64-apple-darwin.tar.gz"
      sha256 "0ce023fcc1bee92542df3e9a334794ff29474d2cfe62637529be0bb9b7106e5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.7.0/aegis-ci-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bed3fd76f53b2d023227628fd6b05bf0d4f746debfa31b957d9fa6ab7c90de41"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.7.0/aegis-ci-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a3ce4f6c2a18a66a54e93a59421a4ec757b8a3bd6fc3cf0c179e1b7ba836296e"
    end
  end

  def install
    bin.install "aegis-ci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aegis-ci --version")
  end
end
