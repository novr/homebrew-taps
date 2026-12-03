class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.0.0"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.0.0/kawarimi-validate_5.0.0_darwin.tar.gz"
  sha256 "360e078cfdfdedada5ec0ad0758d3e096252238c774b8d4b16fefb8e1b7fbeea"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
