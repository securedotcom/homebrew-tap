# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://www.secure.com"
  version "0.1.24"
  # Proprietary: Homebrew has no SPDX id for it, so :cannot_represent is the right value. Terms: LICENSE,
  # https://www.secure.com/terms-and-conditions (customer feedback on 0.1.20, #6f; Majid chose proprietary 2026-12-22).
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.24/secure-darwin-arm64.tar.gz"
      sha256 "8015c7a9ab7d23a214c07284bb9f4d8b1827a473a303328458ee16b75b55da11"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.24/secure-darwin-x64.tar.gz"
      sha256 "d5097d7402d36b44082af4786b855a018b71c7918b78f3032bb5ab5c74cde07d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.24/secure-linux-arm64.tar.gz"
      sha256 "b07bbfcc8bf0067c3d6d709be6c35c95eef0f1ab27ef2160ff3f0f0ff2812836"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.24/secure-linux-x64.tar.gz"
      sha256 "94c9458afbb83a68a28244bdff98921804aae07d7c64e8c51ae3f74118ae9221"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
