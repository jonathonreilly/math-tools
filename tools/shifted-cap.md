---
name: A restricted translation of an affine cap
does: Excludes all short three-term linear relations while preserving bounded inclusion weights on independent triples.
use_when: Affine independence is easy but relations whose coefficients have nonzero sum also matter.
kind: counting
field: Finite geometry
status: proved
checked: Codex · Recomputed the conditioning cost and the three orbit bounds by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-improvement-in-the-Heilbronn-triangle-lower-bound-September-25-2026/main.pdf §5, random cap and inclusion bounds, applied in §7
found: 2026-12-27
---

## Statement

PROVED · For integer $H\ge1$, prime $q\ge2000H^2$, $w=\lfloor q/(1000H^2)\rfloor$, there is a random $s$-set $V\subset\mathbb F_q^3\setminus\{0\}$ with fixed $s\ge w^3/q$. Three distinct members admit no nonzero integer relation modulo $q$ with coefficient vector of Euclidean norm at most $H$. For any ordered triple of targets, write $W=(q^3/s)^3\Pr(\text{all in }V)$. Then $W\ll1$ for affine independence, $W\ll q^3/s$ for linear rank at least two, and $W\ll(q^3/s)^2$ always, with absolute constants. Distinct collinear targets have zero weight.

## Why it works

Intersect the cube $[0,w)^3$ with a translate of the graph of $x^2-\nu y^2$ for a nonsquare $\nu$. Every line meets the graph at most twice by anisotropy. Averaging supplies a translate of size at least $w^3/q$ in the cube. Fix this intersection $S$. Use $V=G(a+S)$ with independent uniform invertible $G$ and uniform $a$ restricted by $\|ma_1\|_q>3Hw$ for $1\le m\le3H$ (least absolute residue). A relation of nonzero sum contradicts the first coordinate after undoing $G$. A zero sum would give affine dependence.

CHECKED · The bad fraction is at most $3H(6Hw+1)/q<1/2$. Thus one can use the unrestricted affine action for an upper bound at cost two. The ordered independent triple denominator is $q^3(q^3-1)(q^3-q)$ against at most $s^3$ choices. For linear rank two or more, fix $a$ and expose just two independent targets, denominator $(q^3-1)(q^3-q)$ against $s^2$. For a single nonzero target use $s/(q^3-1)$. Multiplying by the normalization yields all three bounds.

## Limits

Repeated targets can have short relations. In an integer lift one must charge equality by a sublattice index or count exceptional normals separately (§7). The bounds alone give no small total for this part. I did not recheck the entire alteration.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use seen. Restricting shifts would change the Wilson integral. A factor two on a partition sum already exceeds the logarithmic budget.
- Heilbronn simplex problem — ARGUED, open for extensions. Test whether the cap in the proposed dimension excludes dependence of the required arity. Excluding collinear triples alone fails for four coplanar points.
