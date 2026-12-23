# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://www.secure.com"
  version "0.1.23"
  # Proprietary: Homebrew has no SPDX id for it, so :cannot_represent is the right value. Terms: LICENSE,
  # https://www.secure.com/terms-and-conditions (customer feedback on 0.1.20, #6f; Majid chose proprietary 2026-12-22).
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.23/secure-darwin-arm64.tar.gz"
      sha256 "cf6a1befad5d4089e4ffee3a0dd6dab5820d9dddb3b09057bb3acd13df847821"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.23/secure-darwin-x64.tar.gz"
      sha256 "cf2d4ba97a4e40ffa571a9f57285dd45554fccba2d440dad526d7757ef3c8451"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.23/secure-linux-arm64.tar.gz"
      sha256 "3ab17669a923fa4ce0b2d4a217fd2a81011f9995254eef0469cd939c74e89a6a"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.23/secure-linux-x64.tar.gz"
      sha256 "09bb8df8d94367631ee266e87c063401f50a956cccd5ff6f396537ec51017b91"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
