class UsIrsW9TinHygieneValidator < Formula
  desc "Zero-dependency US IRS Form W-9 TIN hygiene, 82 EIN prefixes & 24% Form 945 CLI"
  homepage "https://w9.locafact.com/"
  url "https://github.com/applecore2002-sketch/us-irs-w9-tin-hygiene-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "e150059b73f786f3f0ef2141140c46b8e57c26704baa0009bcef889cdc9f85b5"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"irs-w9-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/irs-w9-check.mjs" "$@"
    EOS
    chmod 0755, bin/"irs-w9-check"
  end

  test do
    assert_match "irs-w9-check", shell_output("#{bin}/irs-w9-check --help 2>&1", 0)
  end
end
