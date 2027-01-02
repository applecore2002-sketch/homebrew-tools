class AuAtoSuperstreamSaffValidator < Formula
  desc "Zero-dependency Australia ATO SuperStream SAFF CSV, ABN Mod-89, TFN Mod-11 & 12% SG validator CLI"
  homepage "https://superstream.locafact.com/"
  url "https://github.com/applecore2002-sketch/au-ato-superstream-saff-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "d84b6a8cf1cba25bb2002140e9b441571b1209cb07da5bda9f0bdd829ff2681b"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"au-superstream-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/au-superstream-check.mjs" "$@"
    EOS
    chmod 0755, bin/"au-superstream-check"
  end

  test do
    assert_match "au-superstream-check", shell_output("#{bin}/au-superstream-check --help 2>&1", 0)
  end
end
