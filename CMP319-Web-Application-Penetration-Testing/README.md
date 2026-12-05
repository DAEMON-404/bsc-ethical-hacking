<div align="center">
# CMP319 · Web Application Penetration Testing
### Bumtree — Black-box Web Application Test
<br>
![Module](https://img.shields.io/badge/CMP319-Web_Application_Penetration_Testing-56949f?style=for-the-badge&labelColor=faf4ed)
![Pages](https://img.shields.io/badge/Pages-49-9893a5?style=for-the-badge&labelColor=faf4ed)
![LaTeX](https://img.shields.io/badge/Re--typeset-LaTeX-b4637a?style=for-the-badge&labelColor=faf4ed)

</div>

---

A black-box penetration test of the Bumtree web application, run to the OWASP Web Security Testing Guide.

The test begins with no credentials and no source. Reconnaissance maps the
application from `robots.txt` outward, then four vulnerability classes are
confirmed and exploited: SQL injection against the login and search parameters,
both reflected and stored cross-site scripting, local file inclusion, and an
admin login left without protection against brute force.

Each finding carries a proof-of-concept, the request and response that
demonstrate it, a severity and confidence rating, and a specific countermeasure.
A presentation accompanied this submission.

## Structure

1. **Introduction & Methodology**
2. **Reconnaissance & Findings**
3. **Exploitation**
4. **Recommendations & Discussion**
5. **Appendices**

## Tooling

`Burp Suite` `sqlmap` `dirb` `Nikto` `ncat` `OWASP WSTG`

## File

- [`CMP319-Bumtree-Web-App-Penetration-Test.pdf`](CMP319-Bumtree-Web-App-Penetration-Test.pdf) — 49 pages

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
