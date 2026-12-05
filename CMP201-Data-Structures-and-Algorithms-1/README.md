<div align="center">

# CMP201 · Data Structures and Algorithms 1
### AVL Trees — Deletion and Rebalancing
<br>

![Module](https://img.shields.io/badge/CMP201-Data_Structures_1-56949f?style=for-the-badge&labelColor=faf4ed)
![Pages](https://img.shields.io/badge/Pages-9-9893a5?style=for-the-badge&labelColor=faf4ed)
![LaTeX](https://img.shields.io/badge/Re--typeset-LaTeX-b4637a?style=for-the-badge&labelColor=faf4ed)

</div>

---

Height-balanced binary search trees, taken apart and timed.

A harness builds an AVL tree of 5,000 nodes with 2,500 as the root, then removes
three nodes in turn — the leftmost leaf, the node holding 500, and the left
child of the root — timing each deletion separately with
`std::chrono::high_resolution_clock`.

The comprehension work identifies exactly which lines of `AVL::deleteNode()`
detect and correct a **right-left imbalance**, explains `insertNode()` as a
recursive method, and places four missing comments back into an uncommented
implementation. Two extensions follow: an `inOrder()` traversal that prints node
heights alongside values, and a new `getLargestValue()` that walks the rightmost
spine.

Every code excerpt is set as a real listing, and the right-left rotation is
drawn as an actual tree diagram rather than pasted from a screenshot.

## Covered

`AVL trees` `Tree rotations` `Recursion` `Asymptotic analysis` `C++` `std::chrono benchmarking`

## File

- [`CMP201-AVL-Trees-Deletion-and-Rebalancing.pdf`](CMP201-AVL-Trees-Deletion-and-Rebalancing.pdf) — 9 pages

---

> [!NOTE]
> **This document was re-typeset in LaTeX.** The content is unchanged — the same
> answers and the same code. The six code screenshots in the original are now
> real typeset listings, and the rotation diagram is drawn natively in TikZ.
>
> **Names are redacted.** The author appears by handle and student number; the
> university and module staff are named as they were.
