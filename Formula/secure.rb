# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://secure.com"
  version "0.1.16"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.16/secure-darwin-arm64.tar.gz"
      sha256 "5dc838eff0e1283a73da05207e4e4706c2c676c042f4e3bfc78cb8b62346f358"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.16/secure-darwin-x64.tar.gz"
      sha256 "2bad97cac042813562cbe5215c3d73026c00e2db8f759b4d24a4ee07bf77458f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.16/secure-linux-arm64.tar.gz"
      sha256 "ffdee250478cdf000e184446579c747d804e99c507b6bbd95c0cc60298b10c07"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.16/secure-linux-x64.tar.gz"
      sha256 "cb2620183af31d18977c5f3d4605de31dced2a77987e09d210937e17d7da1c55"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
