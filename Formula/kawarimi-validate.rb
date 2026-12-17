class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.7.0"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.7.0/kawarimi-validate_5.7.0_darwin.tar.gz"
  sha256 "dd33ee4aeb4e1a3f5a141e12c47173f22d1620198a5d1c00803720f0efb60eed"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
