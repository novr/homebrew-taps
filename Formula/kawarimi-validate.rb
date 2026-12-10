class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.1.0"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.1.0/kawarimi-validate_5.1.0_darwin.tar.gz"
  sha256 "3c0eaeae59c8f3d694efa8a994f7cc3bc94f3006442aff3a1dd2717750ab6821"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
