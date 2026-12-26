---
name: Forcing columns and pricing the weakest segment
does: Reduce arbitrary end sensitivity on a fixed-width Ising strip to a size-biased minimum problem.
use_when: A positive-probability block fixes an interior cross section up to a common sign.
kind: local-to-global
field: Zero-temperature disordered systems
status: proved
checked: Forcing margin, segment flip and small-ball argument by hand (Codex)
source: https://hexagonmath.org/2612.08054v1 §§2–4, Lemmas 2.4, 3.1, 4.1–4.2 and Theorem B(ii)
found: 2026-12-26
---

## Statement

PROVED. Let $\Lambda$ be a fixed finite connected graph with $k$ vertices. On $[-L,L]\cap\mathbb Z$ times $\Lambda$ minimize $-\sum J_{ij}\sigma_i\sigma_j$ for spins $\pm1$ with arbitrary prescribed end columns. Bonds are independent identically distributed with bounded density bounded below by a positive constant near zero. For $L\ge1$ the probability that some two end prescriptions change satisfaction of a fixed horizontal edge from column 0 to 1 lies between $c/L$ and $C/L$, with positive constants depending on the graph and law. The upper bound also applies to internal edges of column 0.

## Why it works

PROVED. In a block of $2\ell+1$ columns, $\ell\ge2k+1$, constrain all internal couplings to $(a-\eta,a+\eta)$, $a>0$, $0<\eta<a/(4k+1)$, of positive probability. Every minimizer has constant middle column. CHECKED. Otherwise there must be a constant column on either side, since $\ell(a-\eta)>2k(a+\eta)$ makes replacing an all-mixed interior stretch profitable by filling the interior. Equal flanks allow filling between them. Opposite flanks require at least $k+1$ unsatisfied bonds, worse than a straight interface of $k$.

Use independent disjoint test blocks. For consecutive forced columns put $K=(H_- - H_+)/2$ from segment minima for opposite and equal ends. Up to a constant the segment cost is $-Kss'$ for the two signs. Reversing intervening signs and reoptimizing the two end segments changes cost by twice their signed couplings. Only the weakest segment can violate its preferred sign.

PROVED. A typical edge samples a length-biased segment. Vary a bond where the two optimizers disagree. Each constrained energy is the minimum of two affine lines, so on at most three pieces the difference divided by two has nonzero slope of modulus one when active. This gives small-ball cost $O(s)$ times segment length. Adjacent forcing blocks with small joining bonds give a sum of independent bonds and a matching linear lower tail. Integrating against survival of order $L$ other segments removes the logarithmic loss.

## Limits

I did not check the full lower-bound event or the chaos and central limit extensions. The forcing probability can shrink rapidly with width. The statement concerns energy minimizers.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Failed as a uniform block recipe. Requiring every bond in a growing slice to fall in one fixed interval loses probability exponentially in the number of constrained bonds. Also a forced sign leaves a collective mode.
- Uniqueness of the ground-state pair on the planar Edwards–Anderson lattice (2026-12-26) — ARGUED. Test for a random separating contour with a width-independent renewal probability. A straight prescribed block already loses uniformity.
