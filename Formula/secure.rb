# Rendered by packaging/render-formula.sh at release time into securedotcom/homebrew-tap Formula/secure.rb
class Secure < Formula
  desc "Secure.com command line: CVE, software and weakness answers from public data, no account"
  homepage "https://secure.com"
  version "0.1.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.7/secure-darwin-arm64.tar.gz"
      sha256 "398806c2a6525be69632dc517d423fa57044793a103720b768a9e80e05d221d6"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.7/secure-darwin-x64.tar.gz"
      sha256 "5aba97e6c9903cfab47b92137350774ba64d497a25483f82a26ea1460dc5e82f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.7/secure-linux-arm64.tar.gz"
      sha256 "e530b1aa6fda26a93b0c75f164995d575b7172007cbf76473c2edfb304993930"
    end
    on_intel do
      url "https://github.com/securedotcom/homebrew-tap/releases/download/v0.1.7/secure-linux-x64.tar.gz"
      sha256 "baa820f8b5abd15df16508f1f2e9d09a27e1de1a39cfe494f8d13ac5b2e106d2"
    end
  end

  def install
    bin.install "secure"
  end

  test do
    assert_match "secure", shell_output("#{bin}/secure --help")
  end
end
