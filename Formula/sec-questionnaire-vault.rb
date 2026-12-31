class SecQuestionnaireVault < Formula
  desc "Zero-dependency offline Okapi BM25 security questionnaire matcher with explicit GAP flagging"
  homepage "https://sec-questionnaire-vault.applecore-mcp.workers.dev/"
  url "https://github.com/applecore2002-sketch/sec-questionnaire-vault/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "8cc3497208581a2bffb29ba748d54241a5f0e6aa3534f56e27574613b36f3310"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"sec-questionnaire-check").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/sec-questionnaire-check.mjs" "$@"
    EOS
    chmod 0755, bin/"sec-questionnaire-check"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/sec-questionnaire-check --help", 0)
  end
end
