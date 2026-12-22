# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://www.secure.com"
  version "0.1.22"
  # Proprietary: Homebrew has no SPDX id for it, so :cannot_represent is the right value. Terms: LICENSE,
  # https://www.secure.com/terms-and-conditions (customer feedback on 0.1.20, #6f; Majid chose proprietary 2026-12-22).
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.22/secure-darwin-arm64.tar.gz"
      sha256 "5134b81a34018887f256eb84e607a00e7551e451d75bf8c8f3c51e19567973c7"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.22/secure-darwin-x64.tar.gz"
      sha256 "6cf23e7b456945b5987fc6f84a8119e2e64e70ccb4d5a37f3b99d553f1eb338e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.22/secure-linux-arm64.tar.gz"
      sha256 "200b3b860f881ac40fd8038cbc3d7277e86fb1edd7d6b5d5ad4631a119330a39"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.22/secure-linux-x64.tar.gz"
      sha256 "02025f52c5fe2b24603a7ca6e1817a7e932bdd391398b06cafbb5e754fb7cea7"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
