<div align="center">

# CMP417 · Engineering Resilient Systems 1
### A three-part portfolio for ScottishGlen Energy
<br>

![Module](https://img.shields.io/badge/CMP417-Engineering_Resilient_Systems-b4637a?style=for-the-badge&labelColor=faf4ed)
![Parts](https://img.shields.io/badge/Parts-3-9893a5?style=for-the-badge&labelColor=faf4ed)
![Pages](https://img.shields.io/badge/Pages-43-9893a5?style=for-the-badge&labelColor=faf4ed)
![LaTeX](https://img.shields.io/badge/Re--typeset-LaTeX-b4637a?style=for-the-badge&labelColor=faf4ed)

</div>

---

A single running case study — **ScottishGlen**, a small energy-sector operator
under threat from a hacktivist group — approached from three directions:
the code it depends on, the data it can learn from, and the people who use it.

## The three parts

### Part 1 · Software Security
**Securing Kerberos Through Continuous Fuzz Testing**

Two decades of MIT Kerberos 5 CVEs surveyed in MITRE's database, reduced to a
single dominant fault class: memory safety violations. The report recommends
continuous fuzz testing as the secure development practice for a six-person
team, compares it against static analysis, code review and formal verification,
and demonstrates how it would have caught CVE-2022-42898 — an integer overflow
in PAC parsing that OSS-Fuzz did in fact find.

`MIT Kerberos 5` `AFL++` `libFuzzer` `OSS-Fuzz` `AddressSanitizer` `CWE-190`

### Part 2 · Machine Learning
**Classifying Obfuscated Malware in Volatile Memory**

A supervised classifier that triages memory images into Benign, Spyware,
Ransomware and Trojan from Volatility-derived features. Covers the class
imbalance and feature-scale problems in the data, Random Forest against SVM,
a leakage-safe pipeline, and why accuracy is the wrong measure — building the
case for confusion-matrix metrics, ROC-AUC and the Matthews correlation
coefficient instead.

`CIC-MalMem-2022` `VolMemLyzer` `Random Forest` `SVM` `scikit-learn` `SMOTE`

### Part 3 · Human-Centred Security
**Phishing Resilience and Authentication Design**

Phishing as the dominant initial access vector, and password authentication as
the weakest link on the internal web applications. Six layered mitigations —
DMARC, phishing-resistant MFA, a reporting button, targeted simulations with
embedded feedback, just-in-time warnings and a cultural layer — followed by an
authentication redesign around FIDO2 passkeys on platform authenticators.

`FIDO2` `WebAuthn` `DMARC` `SPF/DKIM` `NIST SP 800-63B` `NCSC`

## Files

- [`CMP417-Part1-Securing-Kerberos.pdf`](CMP417-Part1-Securing-Kerberos.pdf) — 14 pages
- [`CMP417-Part2-Machine-Learning.pdf`](CMP417-Part2-Machine-Learning.pdf) — 13 pages
- [`CMP417-Part3-Human-Centred-Security.pdf`](CMP417-Part3-Human-Centred-Security.pdf) — 16 pages

---

> [!NOTE]
> **These reports were re-typeset in LaTeX.** They are rebuilds using a custom
> LaTeX template. **The content is unchanged** — the same findings, evidence,
> analysis and wording as originally submitted. Only the presentation differs,
> together with diagrams and tables that are now drawn natively in LaTeX and
> TikZ rather than pasted as images.
>
> **Names are redacted.** The author appears by handle and student number;
> collaborators on group work appear by initials. The university and module
> staff are named as they were.

<div align="center">
<sub>Written against a fictitious case-study organisation set by the module.</sub>
</div>
