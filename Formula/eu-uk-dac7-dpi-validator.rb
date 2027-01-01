class EuUkDac7DpiValidator < Formula
  desc "Zero-dependency EU DAC7 & UK HMRC MRDPO DPI-XML v1.0 validator & CLI (whole-number xsd:integer)"
  homepage "https://dac7.locafact.com/"
  url "https://github.com/applecore2002-sketch/eu-uk-dac7-dpi-validator/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "e3a2ab04dd23209beadd03e0be21ce92435ece6ce5c5bde8922fafe5aee3d3c9"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"dac7-dpi-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/dac7-dpi-check.mjs" "$@"
    EOS
    chmod 0755, bin/"dac7-dpi-check"
  end

  test do
    assert_match "dac7-dpi-check", shell_output("#{bin}/dac7-dpi-check --help 2>&1", 0)
  end
end
