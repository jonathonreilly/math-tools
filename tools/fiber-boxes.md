---
name: Thick boxes for exact integer-fiber sampling
does: Partition a bounded nonnegative fiber into disjoint affine images of boxes with constant acceptance probability.
use_when: The integer matrix is fixed while binary right sides and aspect ratios grow.
kind: construction
field: Discrete geometry and sampling
status: proved
checked: CHECKED by Codex by deriving the inclusion, lattice fraction and padding count
source: https://hexagonmath.org/2612.08361v1 · Box representation proposition, order of dependence and positive fraction lemmas, then padding lemma
found: 2026-12-26
---

## Statement

PROVED. Fix an integer matrix E with m columns, $m\ge1$. For integer h of bit length L with bounded real $P=\{x\ge0:Ex=h\}$, emptiness of $F=P\cap\mathbb Z^m$ is decidable in $O_E(L)$ bit time. If nonempty, uniform independent draws take expected $O_E(L)$ time each with fair bits. Below, treat each node's equations as including all previous fixed coordinates.

## Why it works

Obtain maxima $M_i$ by a fixed list of vertex maps, pruning empty nodes. On the homogeneous kernel greedily select independent coordinate functionals S in order of increasing maximum. Recover $x=c+Cy$ from $y=x_S$. A rejected row uses only earlier selections, so $C_{ij}\ne0$ implies $M_j\le M_i$. Let $C_*\ge1$ bound row absolute sums and D clear denominators of C and c for integer data over all choices. Set $\delta=1/(2mC_*)$, $K=\lceil D/\delta\rceil$. Branch on all integer values of a selected coordinate with $M_j<K$. Each split lowers dimension. Check a zero-dimensional leaf directly.

CHECKED. Averaging coordinate maximizers gives $p_i\ge M_i/m$. The inner box $|y_j-p_j|\le\delta M_j$ moves row i by at most $M_i/(2m)$. Test residues modulo D for integrality. One passing vector supplies at least $\delta M_j/D$ choices on each inner interval, hence fraction $(\delta/(2D))^{|S|}$ in the integer outer box $[0,M_S]$. Each point has one leaf. Use a fixed-width leaf header and binary coordinates rounded up in bit width. Require zero padding to a common payload length. Reject bad codes. Every point has one code and the largest expanded box loses at most $2^m$ before padding. Only fixed multipliers are needed.

## Limits

Constants can grow rapidly with E. Unbounded fibers and nonuniform factorial weights are outside this lemma. I did not replay the formal files or verify the separate near-entropy bit bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct pressure estimate. Even a spin truncation would require nonuniform weights and growing constraint matrices. A uniform sampler for a single vertex would not control either loss.
