<div align="center">
# CMP416 · Advanced Digital Forensics
### ForensicsLab S1 — Malware Investigation
<br>
![Module](https://img.shields.io/badge/CMP416-Advanced_Digital_Forensics-907aa9?style=for-the-badge&labelColor=faf4ed)
![Pages](https://img.shields.io/badge/Pages-52-9893a5?style=for-the-badge&labelColor=faf4ed)
![LaTeX](https://img.shields.io/badge/Re--typeset-LaTeX-b4637a?style=for-the-badge&labelColor=faf4ed)

</div>

---

A full forensic investigation of the ForensicsLab_S1 malware scenario across three Windows hosts.

Three Windows 10 hosts on one segment behind a firewall, two confirmed
compromised and one suspected. Memory, registry, event log, prefetch and
network evidence are reconstructed into a single master timeline.

The findings turn on a synchronised anti-forensics event — one timestamp shared
by all three hosts — a credential-harvesting PowerShell script, per-host
beaconing behaviour, and the cross-host correlation that ties them into one
infection vector. Persistence locations are examined and what was *absent* is
reported alongside what was found. Every indicator is corroborated, graded and
countered.

## Structure

1. **Scope, Evidence and Method**
2. **Key Findings**
3. **Host and Network Analysis**
4. **Timeline, Conclusions and Recommendations**
5. **Appendices**

## Tooling

`Volatility` `Registry Explorer` `Event Log Explorer` `PECmd` `Wireshark` `Timeline Explorer`

## File

- [`CMP416-ForensicsLab-S1-Investigation.pdf`](CMP416-ForensicsLab-S1-Investigation.pdf) — 52 pages

---

> [!NOTE]
> **This report was re-typeset in LaTeX.** The original submission was a Word
> document; this is a rebuild using a custom LaTeX template. **The content is
> unchanged** — the same findings, evidence, figures, analysis and wording as
> originally submitted. Only the presentation differs, together with a few
> diagrams and tables that were screenshots in the original and are now drawn
> natively in LaTeX and TikZ.
>
> **Names are redacted.** The author appears by handle and student number;
> collaborators on group work appear by initials. The university, module leaders
> and supervisors are named as they were.

<div align="center">
<sub>Carried out in a controlled university lab environment against systems provided for that purpose.</sub>
</div>
