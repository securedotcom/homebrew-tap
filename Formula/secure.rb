# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://secure.com"
  version "0.1.20"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.20/secure-darwin-arm64.tar.gz"
      sha256 "6970eeaafc4544f07afe369ba0d5c1e3915b67a5d445e0cb898484754b362842"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.20/secure-darwin-x64.tar.gz"
      sha256 "e9a1ab293d2238309a7ccfa9acfc9fb7d83b345fda795a0438970573bcacee6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.20/secure-linux-arm64.tar.gz"
      sha256 "2616c03841649d49c6676a66d4f0872d7adcce6b6bbe15d771c87774500865a5"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.20/secure-linux-x64.tar.gz"
      sha256 "52202c0a24422bc3c7fedfff162803dc8a6c6d1cbeccde518669945a49e812e1"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
