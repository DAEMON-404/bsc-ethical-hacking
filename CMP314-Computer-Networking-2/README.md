<div align="center">
# CMP314 · Computer Networking 2
### ACME Network — Map and Security Assessment
<br>
![Module](https://img.shields.io/badge/CMP314-Computer_Networking_2-56949f?style=for-the-badge&labelColor=faf4ed)
![Pages](https://img.shields.io/badge/Pages-66-9893a5?style=for-the-badge&labelColor=faf4ed)
![LaTeX](https://img.shields.io/badge/Re--typeset-LaTeX-b4637a?style=for-the-badge&labelColor=faf4ed)

</div>

---

A full map and security assessment of the undocumented ACME Inc. network, discovered outward from a single Kali host.

ACME had no network documentation. Starting from one Kali host on a single
access subnet, the assessment reconstructs the entire estate — thirteen devices
across ten subnets, four VyOS routers, four workstations, two web servers and a
pfSense firewall segmenting a protected LAN that nobody had recorded — using
only the routing tables and interface output of each device as it was reached.

Every subnet is derived and calculated from the interface masks, every host is
scanned and its open ports tabulated, and each device is reached in turn:
Telnet defaults on the routers, NFS exports and password policy on the
workstations, Shellshock and WordPress on the web servers, and a firewall
bypass that opens the protected LAN and the admin workstation behind it.

The network topology is redrawn as a LaTeX/TikZ diagram, and the subnet
arithmetic, routing table and port tables are set as real LaTeX rather than
reproduced as images.

## Structure

1. **Network Overview**
2. **Scanning & Exploitation**
3. **Countermeasures**
4. **Discussion & Conclusion**
5. **Appendices**

## Tooling

`Nmap` `VyOS` `pfSense` `Metasploit` `Hydra` `OWASP ZAP` `wpscan` `John the Ripper`

## File

- [`CMP314-ACME-Network-Assessment.pdf`](CMP314-ACME-Network-Assessment.pdf) — 66 pages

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
