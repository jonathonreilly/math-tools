---
name: Counting classes through an auxiliary projective image
does: Bound class counts and exceptional proportions without requiring the class label to descend along the auxiliary map.
use_when: A finite-field family has a generically finite observable, while equivalence is coarser than Galois conjugacy.
kind: counting
field: Algebraic geometry and coding theory
status: proved
checked: Codex checked short orbits, the representative-selection inequality and the zero-dimensional exception.
source: https://arxiv.org/pdf/2612.41117v1 §8.5 and proof of Theorem C, pp. 36–39, Lemma 8.5
found: 2026-12-26
---

## Statement

PROVED in the paper's application. CHECKED abstract version. Fix a finite type scheme $X/\mathbb F_{q^a}$ of dimension $d\ge1$, with $q$ a prime power. For an unbounded sequence of multiples $M$ of $a$, put $X_M=X(\mathbb F_{q^M})$. Suppose that

1. $X_M$ labels a set of classes surjectively and the label is constant on $q^a$-Frobenius orbits.
2. Some $V_M\subset X_M$ of size at least $c q^{Md}$ has a map $\Phi_M$ to any set with fibers of size at most $B$.
3. Each class on $V_M$ meets at most $CM$ distinct image values. The constants $c,B,C>0$ are independent of $M$.

Then the class count is $\Theta(q^{Md}/M)$. If every exceptional class has a representative in a fixed closed subscheme $E$ defined over the base with $\dim E\le d-1$, the exceptional proportion is $O(q^{-M})$ for $d\ge2$, $O(Mq^{-M})$ for $d=1$. A fixed finite union of such parameter families suffices for the upper bounds.

## Why it works

CHECKED. On a fixed scheme of dimension $t$, Noether normalization on each affine component (CITED) gives at most $C_X q^{mt}$ points over each eligible extension of degree $m$ over $\mathbb F_q$. Full orbits cost a factor $a/M$. Shorter ones come from proper divisors $m\le M/2$, giving at most $C_X M q^{Mt/2}$ points. This is negligible for $t>0$. At $t=0$ use the constant bound directly. Apply this twice, to $X$ and $E$.

For the lower bound keep one preimage for each distinct image. Even if labels on a fiber disagree, at least $c q^{Md}/B$ chosen points survive and at most $CM$ are charged to each class. In the paper a dense open is intersected with its finitely many Frobenius conjugates to obtain fixed descent data before applying Lang–Weil (CITED).

## Limits

Uniformity matters. A different exceptional locus of growing degree at each extension can defeat the estimate. A positive-dimensional generic fiber loses the lower bound. The code-specific moduli and equivalence lemmas are not inputs I verified.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use seen. A count of finite-field orbits has no supplied comparison with the real compact-group integral, even at one lattice spacing.
