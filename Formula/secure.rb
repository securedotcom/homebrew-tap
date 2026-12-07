# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://secure.com"
  version "0.1.12"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.12/secure-darwin-arm64.tar.gz"
      sha256 "c560b0264882cee3e9bffc05ebb90cc1c81c6ea855a1429a30b895bae7feab2f"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.12/secure-darwin-x64.tar.gz"
      sha256 "09f41ba329a20b8fd93b8945e7bfc86d2189d6cb1c286d865c214fa5f15b3e04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.12/secure-linux-arm64.tar.gz"
      sha256 "0a7ae01236fef14c6cca9ae1d9444167ac46507c782219b1d21f76d2f7d6252b"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.12/secure-linux-x64.tar.gz"
      sha256 "ed989f006f2eee615e1073d0e258c47939bb2e7ffd6a47e38823ce3b6e5c3b25"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
