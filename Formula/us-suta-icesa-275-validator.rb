class UsSutaIcesa275Validator < Formula
  desc "Zero-dependency US State SUTA NASWA/ICESA 275-byte fixed-width quarterly wage validator & CLI"
  homepage "https://icesa.locafact.com/"
  url "https://github.com/applecore2002-sketch/us-suta-icesa-275-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "6fabc37f8a15f4b5fb391827b22491cd1201ffcbbe4d23a55d76d94c5ffa405a"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"suta-icesa-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/suta-icesa-check.mjs" "$@"
    EOS
    chmod 0755, bin/"suta-icesa-check"
  end

  test do
    assert_match "suta-icesa-check", shell_output("#{bin}/suta-icesa-check --help 2>&1", 0)
  end
end
