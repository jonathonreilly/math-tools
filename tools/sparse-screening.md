---
name: Local conditional decoding from coarse Wilson edges
does: Reconstructs joint laws on separated patches with small total variation error from short straight products or randomized letters.
use_when: An interacting SU(2) field at weak bare coupling has widely separated patches and the coarse records can still be dependent.
kind: multiscale
field: Lattice gauge theory and probability
status: proved
checked: CHECKED the decoding implication, geometric transfer to even rectangles and scale count by hand. The nonlinear screening proof and its separate formal parts were not independently verified.
source: https://github.com/rgbeast/pc141-grid/blob/3e0409704717fda188f77dafdf4e04d67f883786/paper.pdf · G. I. Rubtsov, Theorem 1 and Corollary 2.
found: 2027-01-01
---

## Statement

**PROVED.** Use isotropic periodic four-dimensional SU(2) Wilson on an even cube of side $J\ge100R$ with $R=\lceil K\lambda^{-1/2}\log\beta\rceil$ and $A\sqrt{\log\beta/\beta}\le\lambda\le h^{-4}$, $h$ a positive integer. Take $K$, then $A$, then $\beta$ sufficiently large. Partition axes into integer intervals of length $h$ to $2h$. For each coarse edge take the product $u$ along it. Record $u$ or sample a letter $a$ on a maximal $s^{-1/2}$-separated net of the unit three-sphere with probabilities proportional to $\exp(sa\cdot u)$, $s=\beta\lambda h^3$. Use independent coins. For sets $E_i$ of fine links separated by at least $4\ell$, $\ell\ge12R$, retain records whose last link has tail within $\ell$ of $E_i$ in periodic maximum distance. Apply the true conditional law of each $E_i$ given its local records separately to their joint law. Total variation error is at most
$$ C\left(\sum_i |E_i|\right)e^{-c\ell\sqrt\lambda}. $$

## Why it works

**PROVED.** Within-block trees move the products onto single anchors. The anchors control the kernel left by small curls. A local convexity estimate in good charts couples center links, with failures charged to chains of separated exceptional tests in completed samples. Conditional screening allows omitted anchors near the far set. Take this far set to be everything beyond the retained neighborhood. All the other patches and their records can be drawn from it with fresh randomness. Replace patches successively, contracting total variation at each step.

**CHECKED · Even rectangular periods, using Rubtsov's local estimates.** Corollary 2 is stated for cubes. Its decoding bound also follows on $\prod_i(\mathbb Z/J_i)$ with *each* $J_i$ even and at least $100R$. This is my transfer of the argument, with the local lemmas taken from the paper. Here are the dependencies.

1. In §§3–4.3, a block pair across a seam lifts to a rectangle with sides in $[h,4h]$. There are at least three blocks per axis, so no second interface for the same pair. The circulation bound uses the doubled **local** rectangle, never the large periods. Each block still meets eight pairs. The chart and letter estimates use only those pairs, bounded incidence and zero extension of variations. Root frames still make the records one-link observations.
2. In §4.4 put $V_0=\prod_i J_i$. Tree fixing leaves $3V_0+1$ links. Opening the time chains pays for $3(J_0-1)V_0/J_0$ one-link integrals. Their uncanceled powers cost $O((3V_0/J_0+1)\log\beta)=O(V_0)$ since $J_0\ge100R$. For the product tail (12), normalize the elementary cube factors by the $V_0$-th root of the partition ratio. The product over the entire torus still counts every face four times. Reflect between opposite site planes in **one** axis at a time. Both halves are isomorphic. Among maximizing subsets take one with the fewest unlike adjacent pairs. Across any selected unlike pair the two reflected patterns both maximize by conditional Cauchy–Schwarz, and their average number of unlike pairs drops. Hence the maximum is one. This gives (12) with the same uniformity and then the disjoint-witness estimate (14).
3. In §5 balls of radius $R+O(h)$ lift without self-intersection. Thus (15)–(16) apply at a successful center with the same common pins. A shell at distance $3R$ separates because distance changes by at most one along an interaction. Each enlargement still costs at most $4R$ in distance. The backward chain has at least $r/(8R)$ centers for separation $r\ge12R$, spaced by at least $3R$. The number of length-$j$ chains is at most $|E|(CR^4)^j$. The charge to one of two completed samples or to the comparison coins uses (14) and the same conditional disintegrations, so costs at most $3^j\beta^{-Dj/3}$ with the paper's fixed $D\ge90$ here. Summing gives (3). Independent Haar tree variables at the two ends use disjoint blocks. Taking the far set to be the complement of the retained collar allows all the other patches and records to be drawn from that far set. Successive conditional replacement gives (4). No step calls for a coupling of a cube to a different volume.

## Limits

**CHECKED · What the record size really costs.** Return to even time $D$ with $|E_i|=3(2D)^3$ per slice and $4\ell\le D/2$. An even $r$ suffices for parity in the lane. Check the coupling growth on the chosen sequence. For $\beta\asymp\log D$, $\ell\asymp\lambda^{-1/2}\log D$, smallest admissible $\lambda$ and $h=\lfloor\lambda^{-1/4}\rfloor$, the number of recorded edges per slice is of order $D^3\ell/h^4$. This follows by counting coarse vertices in the time collar, since $\ell\gg h$. The ratio to the number of fine links in a slice grows like $\sqrt\lambda\log D\asymp\beta^{3/4}(\log\beta)^{1/4}$. The record is finite and sparse per unit four-volume. Its cardinality alone gives no saving on a three-dimensional slice.

**ARGUED.** This is a mean estimate. The records themselves have an unknown joint law. Prediction of the auxiliary slow modes uses extra pins with continuous values. One cannot use the finite bit budget for those pins or infer unconditional mixing.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · High priority.** On the even $D\times(2D)^3$ box apply the two-copy swap affinity to the letter table for opposite time slices. The transfer of the table bound is dimension-free. Obtaining that bound is open.
