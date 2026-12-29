---
name: Uniform contour flips by dyadic majority rounding
does: Controls random costs inside arbitrary unions of holes by their boundary size instead of their volume.
use_when: A flip has square-root volume fluctuations but exponentially many rough contours are possible.
kind: concentration
field: Random-field statistical mechanics
status: proved
checked: Codex checked the coarse encodings, fluctuation sum and uniform tail. The subsequent phase argument is not certified.
source: https://doi.org/10.5281/zenodo.25646135 §2.1–2.3, pp. 3–5, especially Lemma 2.2
found: 2026-12-27
---

## Statement

**PROVED** (flip part). On the cell lattice \(\mathbb Z^3\), fix an anchor. For \(k\ge1\) take any \(k\)-cell set \(C\) connected by jumps of maximum norm at most 100 and coming within \(200k\) of the anchor. Let \(A\) be any union of finite nearest-neighbor components outside the closed 66-neighborhood of \(C\). For random variables \(F_A\) indexed by all finite sets, suppose uniformly
\[
\|F_A-F_B\|_p\le C_0(\sqrt{q\,|A\triangle B|p}+qp),\qquad p\ge2.
\]
Given \(\eta,\delta>0\), for sufficiently small \(q>0\) depending only on these and \(C_0\), with probability at least \(1-\delta\) simultaneously for every such \(k,C,A\), \(|F_A-F_\varnothing|\le\eta k\).

## Why it works

**CHECKED** Round to dyadic cubes of side \(l\) by strict majority. The original edge boundary has size \(O(k)\). Coordinate paths joining opposite colors inside one cube use each edge at most \(O(l^4)\) times. Thus minority volume is \(O(l)\) per cut edge. Neighboring coarse cubes with different majorities require \(\gtrsim l^2\) cut edges in their union. Hence the rounding costs \(O(kl)\) sites, has \(O(k/l^2)\) coarse boundary edges and is empty for \(l>C\sqrt k\).

Visit witnesses for these edges by a walk through the connected thickening of \(C\), including the approach from the anchor, of length \(O(k)\). In coarse coordinates the total displacement of \(j\) ordered edges is \(O(k/l+j)\). Encoding signs, directions and the absolute displacements by weak compositions costs \(O((k/l^2)\log(el))\) in log cardinality. Exterior value zero determines the rounded set. For adjacent roundings take \(p\) a large multiple of \(u(k/l^2)\log(el)\), at least two. Markov at \(e\) times the norm pays for all pairs. The remaining failure probabilities are summable over \(k,l\) for large \(u\), since \(k\log(el)/l^2\gtrsim\log(ek)\). The cost divided by \(k\) is bounded by a constant times
\(\sum_{l\ {\rm dyadic}}(\sqrt{qu\log(el)/l}+qu\log(el)/l^2)\).
Choose \(u\) before \(q\).

## Limits

**PROVED** The paper derives the increment premise for Gaussian field reversals from a local boundary range and correlation sums. Erasing fields requires an extra deterministic compensation. The estimate above is for flips only. In dimension two the corresponding leading scale cost no longer decays.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct use seen. A center twist is not an independent mean-zero random field. Before considering contours one would need a fluctuation inequality for the actual signed flip costs and a usable surface estimate.
- **ARGUED** Weak-disorder ordering in the three-dimensional random-field Ising model, worked in the paper as the simultaneous contour comparison, conditional on its stated block estimates.
