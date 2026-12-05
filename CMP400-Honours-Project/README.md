<div align="center">
# CMP400 · Honours Project
### NixOS IceBreaker — Honours Dissertation
<br>
![Module](https://img.shields.io/badge/CMP400-Honours_Project-b4637a?style=for-the-badge&labelColor=faf4ed)
![Pages](https://img.shields.io/badge/Pages-79-9893a5?style=for-the-badge&labelColor=faf4ed)
![LaTeX](https://img.shields.io/badge/Re--typeset-LaTeX-b4637a?style=for-the-badge&labelColor=faf4ed)

</div>

---

A declarative NixOS Flake packaging a twelve-category, MITRE ATT&CK-aligned pentesting toolkit — benchmarked side by side against Kali Linux 2025.4.

The question is whether a declarative, reproducible operating system can serve
as a working offensive-security platform in place of an imperative one.
IceBreaker is the artefact: a NixOS Flake that builds a complete pentesting
environment from a single configuration.

It is evaluated against Kali Linux 2025.4 on identical virtualised hardware
across five axes — deployment time, resource use, per-tool throughput, a full
HackTheBox Active Directory engagement run on both, and usability measured by
System Usability Scale and Nielsen heuristics. Reproducibility is tested three
ways: cross-machine hash comparison, temporal rollback to an earlier commit,
and a configuration-drift test.

Every figure is drawn from the raw capture logs, which are included in full as
an appendix.

## Structure

1. **Introduction**
2. **Literature Review**
3. **Methodology**
4. **Results and Evaluation**
5. **Discussion**
6. **Conclusion**
7. **References**
8. **Appendix A — Raw Capture Data**

## Tooling

`NixOS` `Nix Flakes` `VMware Workstation` `hyperfine` `Kali Linux 2025.4` `MITRE ATT&CK`

## Files

- [`CMP400-Unit1-Honours-Project-Proposal.pdf`](CMP400-Unit1-Honours-Project-Proposal.pdf) — 29 pages · Unit 1, the project proposal
- [`CMP400-Unit2-Feasibility-Demo.pdf`](CMP400-Unit2-Feasibility-Demo.pdf) — 21 pages · Unit 2, the feasibility demo
- [`CMP400-Risk-Assessment.pdf`](CMP400-Risk-Assessment.pdf) — 17 pages · risk analysis and health & safety
- [`CMP400-NixOS-IceBreaker-Dissertation.pdf`](CMP400-NixOS-IceBreaker-Dissertation.pdf) — 79 pages · Unit 3, the dissertation
- [`CMP400-NixOS-Security-Distribution-Poster.pdf`](CMP400-NixOS-Security-Distribution-Poster.pdf) — 1 page · A3 poster presented at the feasibility demo

## Presentation

The assessed presentation for this module, rebuilt as a self-contained HTML deck:
[`presentations/`](../presentations/)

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
