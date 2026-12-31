class AuAtoTparValidator < Formula
  desc "Zero-dependency Australian 11-digit ABN Mod-89 validator and ATO TPAR.C01 CLI checker"
  homepage "https://au-ato-tpar-generator.applecore-mcp.workers.dev/"
  url "https://github.com/applecore2002-sketch/au-ato-tpar-validator/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "1bde52f24e7bf134edeace57d815da401a2b8f00f0fdb951e34caf9131603e08"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"au-ato-tpar-check").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/au-ato-tpar-check.mjs" "$@"
    EOS
    chmod 0755, bin/"au-ato-tpar-check"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/au-ato-tpar-check --help", 0)
  end
end
