<div align="center">
# CMP320 · Advanced Ethical Hacking
### ReconMaster · WannaCry Analysis
<br>
![Module](https://img.shields.io/badge/CMP320-Advanced_Ethical_Hacking-56949f?style=for-the-badge&labelColor=faf4ed)
![Pages](https://img.shields.io/badge/Pages-21_%2B_38-9893a5?style=for-the-badge&labelColor=faf4ed)
![LaTeX](https://img.shields.io/badge/Re--typeset-LaTeX-b4637a?style=for-the-badge&labelColor=faf4ed)

</div>

---

Two pieces of work: a reconnaissance tool built from scratch, and a technical dissection of the WannaCry ransomware worm.

### ReconMaster — Development Report

[`CMP320-ReconMaster-Development-Report.pdf`](CMP320-ReconMaster-Development-Report.pdf)

The development of `reconmaster.py`, a network reconnaissance tool that folds
Nmap scanning, Shodan lookups, fping host discovery and several enumeration
techniques into one command-line interface. Six weeks of design, four
instructive failures, and what each one taught — written as a development
report rather than a manual.

### WannaCry — Malware Case Study

[`CMP320-WannaCry-Malware-Analysis.pdf`](CMP320-WannaCry-Malware-Analysis.pdf)

How a single domain registration halted a global cyber attack. A technical
dissection of the ransomware worm that reached over 200,000 computers across
150 countries in May 2017 — its dropper, its EternalBlue propagation, its
hybrid RSA/AES encryption, its Tor command and control, and the kill switch
that stopped it. Static and dynamic analysis, mapped to MITRE ATT&CK, with
indicators of compromise.

## Tooling

`Python` `Nmap` `Shodan` `fping` `CFF Explorer` `Process Monitor` `TCPView` `Wireshark` `INetSim` `IDA` `Any.Run`

## Files

- [`CMP320-ReconMaster-Development-Report.pdf`](CMP320-ReconMaster-Development-Report.pdf) — 21 pages
- [`CMP320-WannaCry-Malware-Analysis.pdf`](CMP320-WannaCry-Malware-Analysis.pdf) — 38 pages
- [`CMP320-ReconMaster-Scripting-Project-Proposal.pdf`](CMP320-ReconMaster-Scripting-Project-Proposal.pdf) — 6 pages · the proposal that preceded the development report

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
