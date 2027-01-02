class PlKsefFa3XmlValidator < Formula
  desc "Zero-dependency Poland KSeF FA(3) XML pre-validator, NIP Mod-11 & API 2.4.0+ BOM guard CLI"
  homepage "https://ksef.locafact.com/"
  url "https://github.com/applecore2002-sketch/pl-ksef-fa3-xml-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "729e87d85cf88e1de0dd2f40eebf301bb74e64340be979564817722d80e4c354"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"pl-ksef-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/pl-ksef-check.mjs" "$@"
    EOS
    chmod 0755, bin/"pl-ksef-check"
  end

  test do
    assert_match "pl-ksef-check", shell_output("#{bin}/pl-ksef-check --help 2>&1", 0)
  end
end
