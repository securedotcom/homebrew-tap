# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://secure.com"
  version "0.1.13"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.13/secure-darwin-arm64.tar.gz"
      sha256 "e5e7a8c7bb68101a9c5dbc9daa252cc0f72156f973399df66a44a2e3645cd153"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.13/secure-darwin-x64.tar.gz"
      sha256 "1470c59886ebeea6eedfa139f7f59a3ccbb92a732b7c320c9c92f9db5acf454a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.13/secure-linux-arm64.tar.gz"
      sha256 "a8c8bdd7c853986579a8a37beb1e8353f0c2abc48a163b133f3b2ff83b0529f2"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.13/secure-linux-x64.tar.gz"
      sha256 "6b3a8d640ed7d967c061c5a595bcb3d23e8c8b5c44feb13ddb4a7931d76d1715"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
