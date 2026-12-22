class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.8.3"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.8.3/kawarimi-validate_5.8.3_darwin.tar.gz"
  sha256 "90eebceac9d62c7f1dc2ba9771cc3b8f734b5c61adcf063cfe8e938161bae762"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
