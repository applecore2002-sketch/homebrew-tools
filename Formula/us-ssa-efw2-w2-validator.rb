class UsSsaEfw2W2Validator < Formula
  desc "Zero-dependency US SSA EFW2 512-byte W-2 wage file validator & CLI (2026 $184,500 OASDI cap)"
  homepage "https://efw2.locafact.com/"
  url "https://github.com/applecore2002-sketch/us-ssa-efw2-w2-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "62393acc4e59167611e284233bef35503f7be5d20564d80f086a242e3585be4b"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"efw2-w2-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/efw2-w2-check.mjs" "$@"
    EOS
    chmod 0755, bin/"efw2-w2-check"
  end

  test do
    assert_match "efw2-w2-check", shell_output("#{bin}/efw2-w2-check --help 2>&1", 0)
  end
end
