class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.5.0"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.5.0/kawarimi-validate_5.5.0_darwin.tar.gz"
  sha256 "3d70e4991f844431b57fa14a06adcb166178e94eb98cdbac9d8c5ad85aea33ed"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
