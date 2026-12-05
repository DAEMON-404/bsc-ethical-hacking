<div align="center">

# CMP104 · Programming with C++
### Cyberpet — Program Documentation
<br>

![Module](https://img.shields.io/badge/CMP104-Programming_with_C++-286983?style=for-the-badge&labelColor=faf4ed)
![Pages](https://img.shields.io/badge/Pages-13-9893a5?style=for-the-badge&labelColor=faf4ed)
![LaTeX](https://img.shields.io/badge/Re--typeset-LaTeX-b4637a?style=for-the-badge&labelColor=faf4ed)

</div>

---

A Tamagotchi-style virtual pet in C++, and an honest account of how it was
built.

The program is one class, `cyberPet`, with four attributes — a name and three
numeric levels for hunger, sleep and mood — and nine functions acting on them.
Three care methods (`feed()`, `bed()`, `entertain()`) each take two points off
the need they address; three status methods report the pet's condition as
strings; `live()` advances time by pushing every level back up; and `isDead()`
decides whether the pet has survived. The `main()` loop ties them together:
prompt, dispatch, let time pass, check for death, repeat.

Two down, one up — every turn the player spends on one need, time passes, and
all three needs grow. Let any one of them run away and the pet dies.

The closing section is a genuine self-review: function names that read badly to
anyone who has not seen the code, the ASCII art that did not make the cut, and
comments that carried too little information.

## Covered

`C++` `Classes and encapsulation` `Game loops` `State management` `Console I/O`

## File

- [`CMP104-Cyberpet-Program-Documentation.pdf`](CMP104-Cyberpet-Program-Documentation.pdf) — 13 pages

---

> [!NOTE]
> **This document was re-typeset in LaTeX.** The content is unchanged — the same
> class description, the same pseudocode, the same reflection. The pseudocode,
> which was flowing body text in the original, is now set as proper code
> listings, and the class and function descriptions are now native tables.
>
> **Names are redacted.** The author appears by handle and student number; the
> university and module staff are named as they were.
