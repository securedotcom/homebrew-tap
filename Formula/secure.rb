# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://secure.com"
  version "0.1.9"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.9/secure-darwin-arm64.tar.gz"
      sha256 "ce9f4a155984ed8869c7b0279711a9799445c87ce418b868f74cb9c8e705d2f1"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.9/secure-darwin-x64.tar.gz"
      sha256 "def49c6d14e2c61ea335b24449e760db35e81122f23cf2a5c09a0433efb4cd09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.9/secure-linux-arm64.tar.gz"
      sha256 "e960ab5067b23750a2a87018e0378bca48a26208e9f5ff862a8c4a341f2fd8fa"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.9/secure-linux-x64.tar.gz"
      sha256 "fdbecd4d46230e7136cfb910f1b4ad1d92435492e7dc19bc4ea39bbb5ace9f18"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
