class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.2.0"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.2.0/kawarimi-validate_5.2.0_darwin.tar.gz"
  sha256 "756ac2fd1bb50877359ecef981f6bd1e2ff751c46fe6ae9b031975ef8ba00567"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
