<div align="center">
# CMP210 · Penetration Testing
### Advanced Network — Penetration Test
<br>
![Module](https://img.shields.io/badge/CMP210-Penetration_Testing-286983?style=for-the-badge&labelColor=faf4ed)
![Pages](https://img.shields.io/badge/Pages-26-9893a5?style=for-the-badge&labelColor=faf4ed)
![LaTeX](https://img.shields.io/badge/Re--typeset-LaTeX-b4637a?style=for-the-badge&labelColor=faf4ed)

</div>

---

A full penetration test of the hosts at 192.168.10.1 and 192.168.10.2 — discovery, enumeration, vulnerability assessment and exploitation, every step evidenced and countered.

The engagement runs as four phases in sequence. Host discovery and a scripted
Nmap sweep establish the attack surface; enum4linux and SMB enumeration pull
domain users, shares, the password policy and the Domain Admins group; a Nessus
scan grades what is exploitable; and the exploitation phase moves from a
credential brute force through remote execution to a Meterpreter session and
credential recovery from the domain hashes.

Each finding is paired with a remedy, ordered by what closes the shortest path
to domain compromise first.

## Structure

1. **Introduction**
2. **Methodology**
3. **Findings and Analysis**
4. **Recommendations and Conclusion**
5. **Appendices**

## Tooling

`Nmap` `enum4linux` `Nessus` `Hydra` `PsExec` `Metasploit / Meterpreter` `Hashcat`

## File

- [`CMP210-Advanced-Network-Penetration-Test.pdf`](CMP210-Advanced-Network-Penetration-Test.pdf) — 26 pages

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
