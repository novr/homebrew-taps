class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.6.0"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.6.0/kawarimi-validate_5.6.0_darwin.tar.gz"
  sha256 "40640766d800567050915b62f2073bce3e306ff0fc4c11fc3a8fe53fd9cfaef8"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
