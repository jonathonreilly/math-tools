---
name: Separating visits by half-open squared-norm bands
does: Assigns keys with at most two visits on a progression and counts their literal words using only three real coefficients in the affine case.
use_when: A random variable must be reused by all points in a geometric class without many collisions on a tested path.
kind: counting
field: Discrete geometry
status: proved
checked: CHECKED by Codex — sharpened the paper's four visits to two by retaining the excluded edge. Verified the separation for a composite base and counted the signs.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Quantitative-Superexponential-Bounds-for-van-der-Waerden-Numbers-September-23-2026/paper.pdf §5, Affinity inside a small box, and §6, Bounded multiplicity of a key and Counting affine signatures
found: 2026-12-27
---

## Statement

PROVED with four visits, CHECKED with two. For $z_j=a+jb$ on $\mathbb T^D$, $0\le j<k$, choose real representatives $Z_j$ and give them box labels from a partition into boxes of coordinate widths $\le w$ with $kw<1$. Assume the $qZ_j$ are pairwise at Euclidean distance at least one, $q>0$. Then the key
$$(\text{box of }Z_j,\lfloor\|q Z_j\|_2^2\rfloor)$$
occurs at most **twice** for any one path.

PROVED. For paths with $Z_j=A+jB$ throughout and $\|Z_j\|^2\le D/4$, suppose there are $T$ words of boxes with their prescribed outer bits. The number of literal words of bits and keys is at most
$$16T\big(k(\lfloor Dq^2/4\rfloor+2)+1\big)^3.$$

## Why it works

CHECKED. On any three visits to one box, even separated visits, the slope cross-difference is an integer vector of sup norm $\le(k-1)w<1$. Thus all visits are on one real line. Parameterize the scaled line by signed unit distance $t$ from the nearest point to the origin. Squared norm is $C+t^2$. Two points on the same closed half-line with $|t-s|\ge1$ have $|t^2-s^2|\ge(t-s)^2\ge1$. They cannot share the same floor. The paper enlarged each half-band to a closed interval of length at most one, losing a factor of two.

PROVED. In [the cyclic construction](return-mesh.md) two distinct terms have nonzero dilated difference $z$ modulo $q^D$. Write $z=q^a u$ with $q\nmid u$. Coordinate $a+1$ has circle separation at least $1/q$ even when $u$ is a nonunit. For a globally affine lift compare $\theta_0+\theta_1j+\theta_2j^2=\|q(A+jB)\|^2$ against the integers from zero through $\lfloor Dq^2/4\rfloor+1$. The arrangement of $s$ planes has at most $16(s+1)^3$ sign patterns including faces, by the independent-equations argument in [anchored-patterns](anchored-patterns.md).

## Limits

The two-point bound is sharp on a line by the pair $t=\pm1/2$. Widening bands or dropping separation invalidates it. Being affine within each box suffices for multiplicity. Counting with three parameters requires a single affine lift for the entire path.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No use seen for a continuous Wilson law without deterministic separation of sample points or affine paths.
- Van der Waerden bounds (2026-12-27) · CHECKED · The improved multiplicity changes both exponents in the [sparse perturbation](literal-flips.md). For other patterns check whether visits interpolate on a curve intersecting each half-open band in a bounded number of separated points. Open in that generality.
