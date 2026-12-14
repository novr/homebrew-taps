class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.4.0"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.4.0/kawarimi-validate_5.4.0_darwin.tar.gz"
  sha256 "296144bbc2652b16f1cced6f3140b1d2740bbd5ebc25680e01b9c115a6060aed"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
