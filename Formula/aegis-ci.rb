class AegisCi < Formula
  desc "Fast single-binary Rust security scanner for AI-era threats and 1-day CVEs"
  homepage "https://github.com/adambernier/aegis-ci"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.9.0/aegis-ci-aarch64-apple-darwin.tar.gz"
      sha256 "f139e2c859148e773e95e59ac84e5e3525956a51a66ebda27bead96ffed4dfec"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.9.0/aegis-ci-x86_64-apple-darwin.tar.gz"
      sha256 "a3e67cdf0d452d9e8efbfeafe1a386bab771f475d6da765439d1e634e6c81731"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.9.0/aegis-ci-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "229c37068d31ea82964fea38f3b2bcee607def834d547166d0cdc2cb9fe049c3"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.9.0/aegis-ci-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3922877de165e4357739a7e2e65bfa2a988f029d268b0f8435ad1488aa3a497d"
    end
  end

  def install
    bin.install "aegis-ci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aegis-ci --version")
  end
end
