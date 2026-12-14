class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.3.0"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.3.0/kawarimi-validate_5.3.0_darwin.tar.gz"
  sha256 "8314934acfc6bea9b4b9ee408442fb4aa1b29790b23e6a81920c5fcbcbc1fd2b"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
