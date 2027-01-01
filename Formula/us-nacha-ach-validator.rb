class UsNachaAchValidator < Formula
  desc "Zero-dependency US 94-byte NACHA (.ach) validator & CSV generator CLI"
  homepage "https://ach.locafact.com/"
  url "https://github.com/applecore2002-sketch/us-nacha-ach-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "e7816f8bd5f29558e98f1298da720db1799cdf1e348ad786e749a771ca518f87"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"nacha-ach-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/nacha-ach-check.mjs" "$@"
    EOS
    chmod 0755, bin/"nacha-ach-check"
  end

  test do
    assert_match "nacha-ach-check", shell_output("#{bin}/nacha-ach-check --help 2>&1", 0)
  end
end
