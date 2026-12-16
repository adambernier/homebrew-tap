class AegisCi < Formula
  desc "Fast single-binary Rust security scanner for AI-era threats and 1-day CVEs"
  homepage "https://github.com/adambernier/aegis-ci"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.0/aegis-ci-aarch64-apple-darwin.tar.gz"
      sha256 "625018358d09dd2c5e04ce1e2c9fcfa3a1e5c8a77c59e5ff996ad08e52e6b7a8"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.0/aegis-ci-x86_64-apple-darwin.tar.gz"
      sha256 "f856bc213fab2363b570626b0c52d6f66ef5c29b55cbda6a3336848411ac1df4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.0/aegis-ci-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c7a7e6de537005ce29b6ebffcbac19ce443661ca872d1c03ba55f7f008810531"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.0/aegis-ci-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f325ae4dacdf70e94317ac8445294082a9e38fbe554566f705292353243f562"
    end
  end

  def install
    bin.install "aegis-ci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aegis-ci --version")
  end
end
