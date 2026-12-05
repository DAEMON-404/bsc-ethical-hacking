<div align="center">

# CMP202 · Data Structures and Algorithms 2
### Mandelbrot Fractal Generator and Word Counter
<br>

![Module](https://img.shields.io/badge/CMP202-Data_Structures_2-56949f?style=for-the-badge&labelColor=faf4ed)
![Pages](https://img.shields.io/badge/Pages-16-9893a5?style=for-the-badge&labelColor=faf4ed)
![LaTeX](https://img.shields.io/badge/Re--typeset-LaTeX-b4637a?style=for-the-badge&labelColor=faf4ed)

</div>

---

Two C++ applications that attack parallelism from opposite ends — one compute
bound on the GPU, one I/O bound across CPU threads — each measured against its
serial equivalent.

**Mandelbrot fractal generator.** Computes the set and renders it as a PNG using
**SYCL**, a cross-platform abstraction for parallel programming. The image is
divided into chunks, each assigned to a GPU thread; per-pixel independence is
what allows the work to be split arbitrarily, and `parallel_for` distributes it.
Synchronisation is implicit through the SYCL command queue.

**Word counter.** Splits a text file across CPU threads with `std::thread`,
counting occurrences of a target word and the file's total. `std::mutex` and
`std::atomic` guard the shared counters; `std::reduce` with a parallel execution
policy folds the per-thread partials together.

The performance evaluation is honest about the result: the word counter scaled
well across thread counts, while the Mandelbrot generator showed no significant
GPU speedup — traced to the dedicated GPU never being detected, so every run
fell back to integrated graphics.

The development log records the real problems: missing SYCL headers, distorted
output from incorrect boundary conditions, race conditions on the shared count,
uneven workload distribution solved with dynamic chunking, and crashes on large
inputs.

## Covered

`C++` `SYCL` `GPU offload` `std::thread` `std::mutex` `std::atomic` `std::reduce` `Parallel reduction`

## File

- [`CMP202-Mandelbrot-Generator-and-Word-Counter.pdf`](CMP202-Mandelbrot-Generator-and-Word-Counter.pdf) — 16 pages

---

> [!NOTE]
> **This report was re-typeset in LaTeX.** The content is unchanged — the same
> measurements, the same conclusions, the same development log. Timing results
> that the original presented as text and screenshots are now native tables and
> a native chart, plotted from the values the original states.
>
> **Names are redacted.** The author appears by handle and student number; the
> university and module staff are named as they were.
