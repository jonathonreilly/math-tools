---
name: Progression-free reduction of an integral complex shell
does: Transfer a constant-modulus algebraic set to integers and quantify the loss from a worst-case norm cutoff.
use_when: A family is strictly convex in each complex embedding and has a prime with degree and ramification one.
kind: construction
field: Additive combinatorics and algebraic number theory
status: proved
checked: CHECKED by Codex by the local quotient, norm divisibility and arc-packing calculations.
source: https://doi.org/10.5281/zenodo.25645245 paper.pdf §4, Theorem 1 and scope discussion, pp. 5–6.
found: 2026-12-28
---

## Statement

**PROVED** for the paper's split-prime construction. **CHECKED** in the following form. Let \(K\) be a CM field of degree \(2f\), \(A\subset\mathcal O_K\) finite, \(|\sigma x|=D\ge1\) for every embedding and every \(x\in A\). Let a rational prime \(q\) have a prime \(\mathfrak p\) above it with residue degree and ramification index one. If \(N=q^a>(4D)^{2f}\), reduction modulo \(\mathfrak p^a\), followed by representatives \(0,\ldots,N-1\) and translation by one, yields a set of \(|A|\) integers with no nonconstant three-term progression. At this cutoff \(|A|<N^{3/4}\).

## Why it works

**CHECKED.** The integer kernel is \(q^a\mathbb Z\), and the target quotient has size \(q^a\), giving the identification. A collision or modular progression gives \(\beta=x-y\) or \(x+z-2y\) in \(\mathfrak p^a\). If nonzero its absolute norm is divisible by \(N\), but at most \((4D)^{2f}\). Thus it vanishes. Strict convexity in one injective embedding forces equality.

For the ceiling divide each of the \(f\) representative circles into \(\lfloor2\pi D\rfloor+1\le8D\) equal arcs of length below one. Equal arc codes would give a nonzero integral difference of absolute norm below one. Hence \(|A|\le(8D)^f\le(4D)^{3f/2}<N^{3/4}\).

## Limits

This obstructs the conservative modulus choice only. The paper clears denominators of norm-one elements by taking ratios in a common ideal class and dividing by their conjugates. No class-field tower input is needed for the transfer. I did not check those external inputs, the exponent claims or the formal sequence theorem.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No use seen for positive continuum estimates.
- Extremal three-term progression-free sets (2026-12-28), ARGUED. A near-linear construction via this worst-case cutoff fails by the ceiling. A smaller modulus must exclude the actual nonzero relation differences.
