class EuPeppolBis3UblValidator < Formula
  desc "Zero-dependency Belgium & EU Peppol BIS 3.0 UBL 2.1 pre-validator & Belgian KBO 0208 Mod-97 CLI"
  homepage "https://peppol.locafact.com/"
  url "https://github.com/applecore2002-sketch/eu-peppol-bis3-ubl-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "594408b6e9da452da7c81fc65ebfa71394c02cc413a36540856fa17a1fb33cf7"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"peppol-ubl-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/peppol-ubl-check.mjs" "$@"
    EOS
    chmod 0755, bin/"peppol-ubl-check"
  end

  test do
    assert_match "peppol-ubl-check", shell_output("#{bin}/peppol-ubl-check --help 2>&1", 0)
  end
end
