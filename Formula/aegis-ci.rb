class AegisCi < Formula
  desc "Fast single-binary Rust security scanner for AI-era threats and 1-day CVEs"
  homepage "https://github.com/adambernier/aegis-ci"
  version "0.8.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.3/aegis-ci-aarch64-apple-darwin.tar.gz"
      sha256 "bbe81ef412214b2746ac3209d3992334fd733353d2a5faf694364923b73952e3"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.3/aegis-ci-x86_64-apple-darwin.tar.gz"
      sha256 "759ff9b97f8955c0f06a1deced23aa801aabbf6da588ba3e0a5f0012eb5d37ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.3/aegis-ci-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62402d9b700800109dce8aa14e9e6927e25affe83cf3109be9b2c6d66df93eda"
    end
    on_intel do
      url "https://github.com/adambernier/aegis-ci/releases/download/v0.8.3/aegis-ci-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "102b977a7238155d696722f7379a0363a89bfe20d797e0457be6d3ce7c9f3bbf"
    end
  end

  def install
    bin.install "aegis-ci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aegis-ci --version")
  end
end
