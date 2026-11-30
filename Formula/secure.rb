# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://secure.com"
  version "0.1.8"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.8/secure-darwin-arm64.tar.gz"
      sha256 "d23a11a67b9fd97cc54c1cf4758e4b6d6f49b0e46e383c35103ed4e6351ef6db"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.8/secure-darwin-x64.tar.gz"
      sha256 "33ca0db4ae4ef64ca3c82d7971a358f1459bf637c7c007aa2767463d07cb9095"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.8/secure-linux-arm64.tar.gz"
      sha256 "f3c926836271a24766291d5156e3ed5cb162f47742f149ef6c86031b72508981"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.8/secure-linux-x64.tar.gz"
      sha256 "dd3f0df288e87a3550f1131031c83cc66a77c14dfd8ea185f8365677c500254d"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
