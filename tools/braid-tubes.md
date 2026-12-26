---
name: Certifying braids with moving root disks
does: Turn approximate paths of polynomial roots into a certified braid of straight segments.
use_when: The root ordering is uncertain and matching roots at sampled endpoints can miss a crossing.
kind: computation-to-proof
field: Algebraic geometry and computational topology
status: proved
checked: CHECKED by Codex by proving the disk count and the collision-free homotopy.
source: https://arxiv.org/pdf/2612.40986v1 — Appendix B.2–3 and §5.3
found: 2026-12-26
---

## Statement

PROVED. Let $P_s(w)$ be a continuous family of nonzero complex polynomials of degree at most $n\ge1$ on a step $-1\le s\le1$. Choose $n$ affine center paths $z_i(s)$ with positive radii $R_i$ giving disjoint disks at every time. For each center expand $P_s(z_i(s))=\sum a_j s^j$ and $\partial_w P_s(z_i(s))=\sum d_j s^j$, allowing a common nowhere-zero denominator cleared on both sides. For polynomial expansions a sufficient test is
$$ n\sum_j |a_j|< R_i\left(|d_0|-\sum_{j\ge1}|d_j|\right). $$
If every test passes, each disk tracks exactly one simple root throughout. Use common centers at adjacent endpoints and the same unordered centers at both ends of a loop. The center braid represents the root braid after identifying base configurations by straight segments inside the initial disks.

## Why it works

CHECKED. Without a root inside, the logarithmic derivative at the center has modulus at most $n/R_i$ by summing reciprocal distances with multiplicities. The coefficient bound contradicts this. Disjointness exhausts the degree. At joins concentric disks are nested, so each tracks the same root. Linear contraction inside each convex disk avoids collisions. Pairwise squared distances between centers are quadratic in time, allowing exact minimum checks.

## Limits

Use certified rational enclosures, subdivide inconclusive steps, and check regular projection for crossing order, signs and endpoints. Extra punctures must be avoided throughout each disk. A wrong initial matching can fail persistently. The paper's geometric inputs, ancillary Magma computations and final group order have not been replayed.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. A finite polynomial approximation to a partition function would also need a uniform analytic remainder and a zero-free margin as degree grows. The disk test gives neither.
