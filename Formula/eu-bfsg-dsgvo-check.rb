class EuBfsgDsgvoCheck < Formula
  desc "Zero-dependency offline EU BFSG (WCAG 2.2 AA) and DSGVO Google Fonts/tracker HTML auditor"
  homepage "https://eu-bfsg-dsgvo-guard.applecore-mcp.workers.dev/"
  url "https://github.com/applecore2002-sketch/eu-bfsg-dsgvo-check/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "6f49e525f50a7177d685ffc22a60c5ffaf0f043a70af345e73d1ffbae9b6e43d"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"eu-bfsg-dsgvo-check").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/eu-bfsg-dsgvo-check.mjs" "$@"
    EOS
    chmod 0755, bin/"eu-bfsg-dsgvo-check"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/eu-bfsg-dsgvo-check --help", 0)
  end
end
