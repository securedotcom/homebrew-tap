# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://secure.com"
  version "0.1.18"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.18/secure-darwin-arm64.tar.gz"
      sha256 "e1567976ccf15ee693924736eb66795467a6a990e480abd9ac589789ffbe12d2"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.18/secure-darwin-x64.tar.gz"
      sha256 "9f17d06051d097529961976ec676559e795ab51bd51c48ce3a71908360d2cc8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.18/secure-linux-arm64.tar.gz"
      sha256 "a0a18e71f8c85f5a3d295d1f8752b23c4434a86844be6a1582d097d53cd6a62a"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.18/secure-linux-x64.tar.gz"
      sha256 "8cffa2b3d32ac8f19d5e30a2df1d93fd1cbb57653fa72ac3ae14ee1a6ed30dd0"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
