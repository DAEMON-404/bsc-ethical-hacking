<div align="center">

# CMP102 · Software Design
### Darts Simulation — Design Plan
<br>

![Module](https://img.shields.io/badge/CMP102-Software_Design-286983?style=for-the-badge&labelColor=faf4ed)
![Pages](https://img.shields.io/badge/Pages-6-9893a5?style=for-the-badge&labelColor=faf4ed)
![LaTeX](https://img.shields.io/badge/Re--typeset-LaTeX-b4637a?style=for-the-badge&labelColor=faf4ed)

</div>

---

Design before code. A darts simulation specified as a UML class model and
pseudocode, with no implementation written yet — the point of the exercise being
that the structure is settled first.

Two classes carry the whole simulation: a `Dartboard` holding the board and the
throw mechanics, and a `Player` holding a name, a rate of success and a
single-number success rate. Repeated games of 301 are played out, alternating
throws until a player reaches zero, accumulating game lengths and win counts.

The UML diagram is redrawn natively rather than pasted, and every pseudocode
block is reproduced with its original structure intact.

## Covered

`UML class diagrams` `Pseudocode` `Object modelling` `Simulation design` `Probability in game logic`

## File

- [`CMP102-Darts-Simulation-Design-Plan.pdf`](CMP102-Darts-Simulation-Design-Plan.pdf) — 6 pages

---

> [!NOTE]
> **This document was re-typeset in LaTeX.** The content is unchanged — the same
> class model, the same pseudocode, the same success rates. The UML diagram is
> now drawn natively in TikZ rather than pasted as an image.
>
> **Names are redacted.** The author appears by handle and student number; the
> university and module staff are named as they were.
