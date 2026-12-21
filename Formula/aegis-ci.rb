class AegisCi < Formula
  desc "Fast single-binary Rust security scanner for AI-era threats and 1-day CVEs"
  homepage "https://github.com/adambernier/aegis-ci"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.2/aegis-ci-aarch64-apple-darwin.tar.gz"
      sha256 "94aa2e4eafc638d8b65f0bf89b5ca93a2a2841606609ab8d7a24371abea68d04"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.2/aegis-ci-x86_64-apple-darwin.tar.gz"
      sha256 "11f1b537047c4b10dfc6d612fd3ff6a8e0923785ef7812da9d9751c7c780c6f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.2/aegis-ci-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5217776c978bb1bc49371d2a0cca2123efb206b910da68290cbbeae0a4966e1"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.2/aegis-ci-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "11778c1ead5dd780d123bb3a9b2fb31c7c4d1ce4ba004e1bfbe16b6ffe2a90aa"
    end
  end

  def install
    bin.install "aegis-ci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aegis-ci --version")
  end
end
