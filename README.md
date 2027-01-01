# LocaFact Homebrew Tap (`applecore2002-sketch/homebrew-tools`)

Zero-dependency, 100% offline local CLI compliance validators for EU, UK, Australian, and B2B SaaS engineering teams.

```bash
brew tap applecore2002-sketch/tools https://github.com/applecore2002-sketch/homebrew-tools
```

## Available Formulae (4)

| Formula | Install Command | Official Web Tool (`*.locafact.com`) | What It Checks Offline |
| --- | --- | --- | --- |
| **`eu-uk-dac7-dpi-validator`** | `brew install applecore2002-sketch/tools/eu-uk-dac7-dpi-validator` | https://dac7.locafact.com/ | EU DAC7 & UK HMRC MRDPO OECD DPI-XML v1.0, UK UTR Mod-11, IBAN Mod-97, €2,000 / 30-tx exemption |
| **`eu-bfsg-dsgvo-check`** | `brew install applecore2002-sketch/tools/eu-bfsg-dsgvo-check` | https://bfsg.locafact.com/ | German BFSG / EU EAA WCAG 2.2 AA contrast (exact unrounded precision) & DSGVO external CDN/Google Fonts leak audit |
| **`sec-questionnaire-vault`** | `brew install applecore2002-sketch/tools/sec-questionnaire-vault` | https://secvault.locafact.com/ | Deterministic zero-hallucination SIG Lite / CAIQ security questionnaire matcher from local Markdown/JSON vault |
| **`au-ato-tpar-validator`** | `brew install applecore2002-sketch/tools/au-ato-tpar-validator` | https://tpar.locafact.com/ | Australian ATO `TPAR.C01` 628-byte fixed-width generator & ABN Modulus-89 checksum validator |

All CLI engines are MIT-licensed, zero external runtime dependencies beyond Node.js, and never upload files to any third-party cloud.
