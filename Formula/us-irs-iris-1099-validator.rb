class UsIrsIris1099Validator < Formula
  desc "Zero-dependency US IRS IRIS 1099-NEC & 1099-MISC CSV validator & auto-chunker CLI"
  homepage "https://1099.locafact.com/"
  url "https://github.com/applecore2002-sketch/us-irs-iris-1099-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "bf0613bcfb729cd79e6d84149cd49c1e5c5fbdcbe1145a4fc86d2760cffa6bfa"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"iris-1099-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/iris-1099-check.mjs" "$@"
    EOS
    chmod 0755, bin/"iris-1099-check"
  end

  test do
    assert_match "iris-1099-check", shell_output("#{bin}/iris-1099-check --help 2>&1", 0)
  end
end
