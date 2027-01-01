class EuSepaPain001V09Validator < Formula
  desc "Zero-dependency EU SEPA ISO 20022 pain.001.001.09 structured-address XML validator & CLI"
  homepage "https://sepa.locafact.com/"
  url "https://github.com/applecore2002-sketch/eu-sepa-pain001-v09-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "e83029fa7c0010a54c6cd1afe9f0cf2c5f0030ebb176b1a60994553a911f4099"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"sepa-pain001-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/sepa-pain001-check.mjs" "$@"
    EOS
    chmod 0755, bin/"sepa-pain001-check"
  end

  test do
    assert_match "sepa-pain001-check", shell_output("#{bin}/sepa-pain001-check --help 2>&1", 0)
  end
end
