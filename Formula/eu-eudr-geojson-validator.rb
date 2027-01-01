class EuEudrGeojsonValidator < Formula
  desc "Zero-dependency EU EUDR GeoJSON & TRACES NT polygon pre-validator & auto-repair CLI"
  homepage "https://eudr.locafact.com/"
  url "https://github.com/applecore2002-sketch/eu-eudr-geojson-validator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "b90274d7196824da8bcb63a378c0b76343d1ffa8bb6b0573ebf4e191d0ca7fed"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"eudr-geojson-check").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/eudr-geojson-check.mjs" "$@"
    EOS
    chmod 0755, bin/"eudr-geojson-check"
  end

  test do
    assert_match "eudr-geojson-check", shell_output("#{bin}/eudr-geojson-check --help 2>&1", 0)
  end
end
