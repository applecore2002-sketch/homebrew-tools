class UkHmrcMtdItsaValidator < Formula
  desc "Zero-dependency UK HMRC MTD for ITSA quarterly bridging CSV & SA103/SA105 validator CLI"
  homepage "https://mtd.locafact.com/"
  url "https://github.com/applecore2002-sketch/uk-hmrc-mtd-itsa-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "a5e3348fbd417687df26667b9e668097fd76ad71726b603654a03c8449086602"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"mtd-itsa-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/mtd-itsa-check.mjs" "$@"
    EOS
    chmod 0755, bin/"mtd-itsa-check"
  end

  test do
    assert_match "mtd-itsa-check", shell_output("#{bin}/mtd-itsa-check --help 2>&1", 0)
  end
end
