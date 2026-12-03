# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://secure.com"
  version "0.1.10"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.10/secure-darwin-arm64.tar.gz"
      sha256 "18b0c254ba91618fbb2c61976045de83062e96c4e207a190f9e8dbd936716b0b"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.10/secure-darwin-x64.tar.gz"
      sha256 "b51d73743b669efb3088eaf8f6e1804e55a6718b16bf229c12b4da323aa70e01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.10/secure-linux-arm64.tar.gz"
      sha256 "2c737fa4f052d15699aeabc9d368ad5fd30001ca2e53224bfdb77daab7404371"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.10/secure-linux-x64.tar.gz"
      sha256 "4d5197ea74a36a96ba47e699e3471c1fb576ade37df779c574f7f652e9dbbe84"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
