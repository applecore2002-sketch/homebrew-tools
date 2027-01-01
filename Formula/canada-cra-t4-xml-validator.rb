class CanadaCraT4XmlValidator < Formula
  desc "Zero-dependency Canada CRA T4 XML (T619 + T4Slip + T4Summary) validator & CLI (SIN Luhn & 2026 CPP/CPP2/EI)"
  homepage "https://t4.locafact.com/"
  url "https://github.com/applecore2002-sketch/canada-cra-t4-xml-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "e9f192c9948661dce5e50aba77865959597318864867ae0220f6f987e738c1c0"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"cra-t4-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/cra-t4-check.mjs" "$@"
    EOS
    chmod 0755, bin/"cra-t4-check"
  end

  test do
    assert_match "cra-t4-check", shell_output("#{bin}/cra-t4-check --help 2>&1", 0)
  end
end
