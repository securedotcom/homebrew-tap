# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://www.secure.com"
  version "0.1.25"
  # Proprietary: Homebrew has no SPDX id for it, so :cannot_represent is the right value. Terms: LICENSE,
  # https://www.secure.com/terms-and-conditions (customer feedback on 0.1.20, #6f; Majid chose proprietary 2026-12-22).
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.25/secure-darwin-arm64.tar.gz"
      sha256 "6079c6fb22989a6cddd78eb82894a81f781b849b9964c8a03e09bf8c8da4f26a"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.25/secure-darwin-x64.tar.gz"
      sha256 "5fd7b4ea59bbf0371f7147ad2cd96f0f738982eaa112f3ee2ebe114cf55dce30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.25/secure-linux-arm64.tar.gz"
      sha256 "6c73847d285ff561ee0816a1e4b7814fc1e273149b10fb0fff0f54122d0bb3ef"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.25/secure-linux-x64.tar.gz"
      sha256 "bebe756dd41262f252851e10d365531b84d93ec0b44c4b426a9ce693132b081d"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
