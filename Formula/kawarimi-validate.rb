class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.8.0"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.8.0/kawarimi-validate_5.8.0_darwin.tar.gz"
  sha256 "41eb23089b51d27284a78c3ce1eb6305b3b4f78278e835ed47161a159b9645f8"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
