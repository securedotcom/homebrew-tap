# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://secure.com"
  version "0.1.11"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.11/secure-darwin-arm64.tar.gz"
      sha256 "7e2b128e6d55a5280f15d830340ccaf9c129fa00bf885e98b3881e8e5c48702c"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.11/secure-darwin-x64.tar.gz"
      sha256 "71965f94e9c90cc5d0573b1f0b9beb122e1fbf944fff937141c2bf92de8b35ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.11/secure-linux-arm64.tar.gz"
      sha256 "2db6e66a9ff89c8a0cc4b9d268100fde5b82141868cdaeef5d024cb453a0ad6a"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.11/secure-linux-x64.tar.gz"
      sha256 "8c163b9543ff5ce2dc59b04bedb0e1a6131c331ab187a75e1abefa29569609b2"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
