class McpSkillSecurityScanner < Formula
  desc "Zero-dependency static OWASP MCP & SKILL.md security scanner and SHA-256 rug-pull lockfile CLI"
  homepage "https://mcpscan.locafact.com/"
  url "https://github.com/applecore2002-sketch/mcp-skill-security-scanner/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "7fae261f8dfeb6c178873001c83d9bc84dfac535121d6befc8feb240b395bd30"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"mcp-skill-scan").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/mcp-skill-scan.mjs" "$@"
    EOS
    chmod 0755, bin/"mcp-skill-scan"
  end

  test do
    assert_match "mcp-skill-scan", shell_output("#{bin}/mcp-skill-scan --help 2>&1", 0)
  end
end
