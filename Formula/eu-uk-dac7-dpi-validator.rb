class EuUkDac7DpiValidator < Formula
  desc "Zero-dependency EU DAC7 & UK HMRC MRDPO OECD DPI-XML v1.0 validator CLI"
  homepage "https://dac7.locafact.com/"
  url "https://github.com/applecore2002-sketch/eu-uk-dac7-dpi-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "106c0dbe6d0577984f51e88f787bfb567efad07ff93ea02ef08af7573efc35b4"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"dac7-dpi-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/./bin/dac7-dpi-check.mjs" "$@"
    EOS
    chmod 0755, bin/"dac7-dpi-check"
  end

  test do
    assert_match "dac7", shell_output("#{bin}/dac7-dpi-check --help 2>&1", 0).downcase
  end
end
