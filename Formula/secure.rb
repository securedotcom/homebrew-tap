# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://secure.com"
  version "0.1.17"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.17/secure-darwin-arm64.tar.gz"
      sha256 "72271488130a85d6999125bba8b67f24f18492750b3170875e4c30ebe896baea"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.17/secure-darwin-x64.tar.gz"
      sha256 "d400ef6873c53a684007ef026656f3861e5feb5c5bedbcd20304ef0f660e9e28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.17/secure-linux-arm64.tar.gz"
      sha256 "7e19dfd6bffa8ffe24d7c9c05ea31ae78094fff7d84364622cdbdcf1cc119987"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.17/secure-linux-x64.tar.gz"
      sha256 "722e99e543884ca43050781a988c64b88875f482ae0fc9f680ec32c8ff0489ae"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
