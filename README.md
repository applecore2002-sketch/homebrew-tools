# LocaFact Homebrew Tap (`applecore2002-sketch/homebrew-tools`)

Zero-dependency, 100% offline local CLI security, compliance, payroll, tax, sustainability & payment validators for US, EU, Belgium, UK, Poland, Canadian, Australian, and B2B SaaS engineering & finance teams.

```bash
brew tap applecore2002-sketch/tools https://github.com/applecore2002-sketch/homebrew-tools
```

## Available Formulae (18)

| Formula | Install Command | Official Web Tool (`*.locafact.com`) | What It Checks Offline |
| --- | --- | --- | --- |
| **`us-irs-w9-tin-hygiene-validator`** | `brew install applecore2002-sketch/tools/us-irs-w9-tin-hygiene-validator` | https://w9.locafact.com/ | US IRS Form W-9 TIN hygiene: 82 official IRS EIN prefixes, Excel 8-digit SSN catch, SMLLC check & 24% Form 945 / CP2100 B-Notices |
| **`eu-peppol-bis3-ubl-validator`** | `brew install applecore2002-sketch/tools/eu-peppol-bis3-ubl-validator` | https://peppol.locafact.com/ | Belgium & EU Peppol BIS 3.0 UBL 2.1: Belgian `0208` KBO/BCE Mod-97, 20+ EAS schemes, `R003` BuyerRef & `BR-CO-10/15` math |
| **`mcp-skill-security-scanner`** | `brew install applecore2002-sketch/tools/mcp-skill-security-scanner` | https://mcpscan.locafact.com/ | Static OWASP MCP01–MCP06 & `SKILL.md` prompt injection, `curl|bash`, unpinned `npx` & SHA-256 rug-pull lockfiles |
| **`pl-ksef-fa3-xml-validator`** | `brew install applecore2002-sketch/tools/pl-ksef-fa3-xml-validator` | https://ksef.locafact.com/ | Poland KSeF `FA(3)` XML (mandatory Jan 1, 2027): 10-digit NIP Mod-11, API 2.4.0+ zero-BOM guard & `P_13/P_14/P_15` VAT math |
| **`au-ato-superstream-saff-validator`** | `brew install applecore2002-sketch/tools/au-ato-superstream-saff-validator` | https://superstream.locafact.com/ | Australia ATO SuperStream SAFF CSV: ABN Mod-89, TFN Mod-11, APRA USI, SMSF ESA/BSB & FY 26-27 12.0% SG shortfall audit |
| **`us-suta-icesa-275-validator`** | `brew install applecore2002-sketch/tools/us-suta-icesa-275-validator` | https://icesa.locafact.com/ | US State SUTA NASWA/ICESA 275-byte fixed-width `A/B/E/S/T/F` wage files, Excel leading-zero SSNs & implied-cent S/T/F totals |
| **`eu-ec-sales-list-zm-validator`** | `brew install applecore2002-sketch/tools/eu-ec-sales-list-zm-validator` | https://esl.locafact.com/ | EU EC Sales List & German BZSt ELSTER ZM CSV/XML: EU-27 VAT math checksums, domestic/non-EU exclusion & whole-EUR aggregation |
| **`canada-cra-t4-xml-validator`** | `brew install applecore2002-sketch/tools/canada-cra-t4-xml-validator` | https://t4.locafact.com/ | Canada CRA T4 XML (`T619 + T4Slip + T4Summary`), SIN Luhn Mod-10 & 2026 CPP/CPP2/EI statutory caps |
| **`uk-hmrc-mtd-itsa-validator`** | `brew install applecore2002-sketch/tools/uk-hmrc-mtd-itsa-validator` | https://mtd.locafact.com/ | UK HMRC MTD for ITSA 2026-27 quarterly bridging CSV & SA103/SA105 validator, UK UTR Mod-11 & £30k/£50k/£90k watch |
| **`us-ssa-efw2-w2-validator`** | `brew install applecore2002-sketch/tools/us-ssa-efw2-w2-validator` | https://efw2.locafact.com/ | US SSA Pub 42-007 512-byte EFW2 W-2 (`RA/RE/RW/RT/RF`), 2026 $184,500 OASDI cap, Excel SSN/ZIP traps |
| **`eu-eudr-geojson-validator`** | `brew install applecore2002-sketch/tools/eu-eudr-geojson-validator` | https://eudr.locafact.com/ | EU EUDR (Reg. 2023/1115) TRACES NT GeoJSON validator & auto-repair: >4 ha geodesic area, open rings, Z-strip, Lat/Lon swaps |
| **`eu-sepa-pain001-v09-validator`** | `brew install applecore2002-sketch/tools/eu-sepa-pain001-v09-validator` | https://sepa.locafact.com/ | EU SEPA ISO 20022 `pain.001.001.09` structured `PstlAdr` XML builder & legacy `.03`/`<AdrLine>` auditor |
| **`us-nacha-ach-validator`** | `brew install applecore2002-sketch/tools/us-nacha-ach-validator` | https://ach.locafact.com/ | US 94-byte NACHA (`.ach`) generator & deep validator: ABA Mod-10, Entry Hash & 10-line blocking |
| **`us-irs-iris-1099-validator`** | `brew install applecore2002-sketch/tools/us-irs-iris-1099-validator` | https://1099.locafact.com/ | US IRS IRIS 1099-NEC / 1099-MISC Pub 5717 CSV hygiene, Excel leading-zero SSN/ZIP catch, 100/250-row chunking |
| **`eu-uk-dac7-dpi-validator`** | `brew install applecore2002-sketch/tools/eu-uk-dac7-dpi-validator` | https://dac7.locafact.com/ | EU DAC7 & UK HMRC MRDPO OECD DPI-XML v1.0 (`v1.1.0` whole-number `xsd:integer`, existing XML check, UK UTR Mod-11) |
| **`eu-bfsg-dsgvo-check`** | `brew install applecore2002-sketch/tools/eu-bfsg-dsgvo-check` | https://bfsg.locafact.com/ | German BFSG / EU EAA WCAG 2.2 AA contrast (exact unrounded precision) & DSGVO external CDN/Google Fonts leak audit |
| **`sec-questionnaire-vault`** | `brew install applecore2002-sketch/tools/sec-questionnaire-vault` | https://secvault.locafact.com/ | Deterministic zero-hallucination SIG Lite / CAIQ security questionnaire matcher from local Markdown/JSON vault |
| **`au-ato-tpar-validator`** | `brew install applecore2002-sketch/tools/au-ato-tpar-validator` | https://tpar.locafact.com/ | Australian ATO `TPAR.C01` 628-byte fixed-width generator & ABN Modulus-89 checksum validator |
