class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.8.4"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.8.4/kawarimi-validate_5.8.4_darwin.tar.gz"
  sha256 "a6c94f1d6c5687421681fd4ce69a099aa2e6b85568d87806a421ebc574d6c961"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
