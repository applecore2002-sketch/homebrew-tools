class EuEcSalesListZmValidator < Formula
  desc "Zero-dependency EU EC Sales List (German BZSt ZM) & EU-27 VAT ID checksum validator & CLI"
  homepage "https://esl.locafact.com/"
  url "https://github.com/applecore2002-sketch/eu-ec-sales-list-zm-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "2b43c9492916e5438e499c4838d3f0d786a959ae9acf37db7482d552e4cabe35"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"eu-esl-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/eu-esl-check.mjs" "$@"
    EOS
    chmod 0755, bin/"eu-esl-check"
  end

  test do
    assert_match "eu-esl-check", shell_output("#{bin}/eu-esl-check --help 2>&1", 0)
  end
end
