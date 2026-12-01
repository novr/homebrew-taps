class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "4.4.0"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v4.4.0/kawarimi-validate_4.4.0_darwin.tar.gz"
  sha256 "8bc4c082325b66f0a232808cff45371c039ba47a4404a8c605b22708d5bbd32b"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
