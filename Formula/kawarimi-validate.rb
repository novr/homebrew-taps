class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.8.2"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.8.2/kawarimi-validate_5.8.2_darwin.tar.gz"
  sha256 "e7af66c8bff193b9bb18dd53b43f087505cb315d5a5e4ef0cb0b39e9a8cd06ac"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
