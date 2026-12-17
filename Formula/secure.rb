# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://secure.com"
  version "0.1.19"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.19/secure-darwin-arm64.tar.gz"
      sha256 "0baf0e2a18c6c676978449ea889c6dc5e0756f1938844191a8e546d3aa286b6d"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.19/secure-darwin-x64.tar.gz"
      sha256 "1d9c08593f3d5b6beb457ac5744453a4f421251076a1da55c494fa4940f9bffe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.19/secure-linux-arm64.tar.gz"
      sha256 "214cf0acb68fd208bbe6392e8871d2e96317fb6954996e0b9d1a96916747ed53"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.19/secure-linux-x64.tar.gz"
      sha256 "b083c58fd47623eb49b846a4cc9b286a5fee07cd9664feba19f56ef90078caa9"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
