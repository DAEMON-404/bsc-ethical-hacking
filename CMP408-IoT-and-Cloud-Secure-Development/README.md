<div align="center">
# CMP408 · IoT and Cloud Secure Development
### Wi-Fi Scanner — IoT Mini-Project
<br>
![Module](https://img.shields.io/badge/CMP408-IoT_and_Cloud_Secure_Development-907aa9?style=for-the-badge&labelColor=faf4ed)
![Pages](https://img.shields.io/badge/Pages-18-9893a5?style=for-the-badge&labelColor=faf4ed)
![LaTeX](https://img.shields.io/badge/Re--typeset-LaTeX-b4637a?style=for-the-badge&labelColor=faf4ed)

</div>

---

A Raspberry Pi Zero 2 W built into a standalone IoT sensor that scans the wireless environment and ships its results to Amazon S3 over HTTPS.

The device scans the wireless environment with `iwlist`, classifies every access
point it finds — open networks, WEP, hidden SSIDs — and archives the results to
an S3 bucket over HTTPS, running headless and unattended.

The report covers the hardware and architecture, the scanning and
classification logic, the cloud upload path and its credential handling, and an
assessment of what the finished sensor detects and where it falls short.

## Structure

1. **Device and Architecture**
2. **Implementation and Cloud**
3. **Results and Assessment**

## Tooling

`Raspberry Pi Zero 2 W` `iwlist` `Python` `boto3` `Amazon S3` `systemd`

## Files

- [`CMP408-WiFi-Scanner-IoT-Mini-Project.pdf`](CMP408-WiFi-Scanner-IoT-Mini-Project.pdf) — 18 pages
- [`CMP408-Raspberry-Pi-IoT-Poster.pdf`](CMP408-Raspberry-Pi-IoT-Poster.pdf) — 1 page · A3 conference poster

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
