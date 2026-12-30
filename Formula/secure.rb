# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://www.secure.com"
  version "0.1.26"
  # Proprietary: Homebrew has no SPDX id for it, so :cannot_represent is the right value. Terms: LICENSE,
  # https://www.secure.com/terms-and-conditions (customer feedback on 0.1.20, #6f; Majid chose proprietary 2026-12-22).
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.26/secure-darwin-arm64.tar.gz"
      sha256 "ff08fe967baddb52d2dd07c674efac795523bd9e71308d7e5970da9545d8cf4e"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.26/secure-darwin-x64.tar.gz"
      sha256 "5c39f9eae1bfb084cde9099c7222b15e951d32627142ad66accf1e6925cd3d4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.26/secure-linux-arm64.tar.gz"
      sha256 "61e2c0939601cd002be9a23b5ce838d540bf1808d84df4ea52a4c2a6c73b105c"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.26/secure-linux-x64.tar.gz"
      sha256 "d3993cbf92c54bb681af0e33078e3d7bd59907525b9b8c36292931fbb3e584b6"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
