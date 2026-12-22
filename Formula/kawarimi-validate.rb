class KawarimiValidate < Formula
  desc "Fail on structural mock/scenario JSON issues that runtime only warns about."
  homepage "https://github.com/novr/Kawarimi"
  version "5.8.1"
  license "MIT"

  url "https://github.com/novr/Kawarimi/releases/download/v5.8.1/kawarimi-validate_5.8.1_darwin.tar.gz"
  sha256 "04ac18744cc45c8dee20ecde4e57554e7e1cf5b59054456649e03715bf9594cf"
  depends_on :macos

  def install
    bin.install "kawarimi-validate"
  end

  test do
    output = shell_output("#{bin}/kawarimi-validate --help")
    assert_match "kawarimi-validate", output
  end
end
