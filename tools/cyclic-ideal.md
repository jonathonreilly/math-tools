---
name: An adjugate ideal for cyclic defects
does: Read the scheme of failure of a cyclic vector and keep its infinitesimal structure under rank-one changes of lift.
use_when: A characteristic polynomial and a vanishing order lose data at a collision of spectral points.
kind: algebraic
field: Higgs bundles and algebraic geometry
status: proved
checked: Codex verified the coefficient pairing, rank-one invariance and a pair of length-three local rings.
source: https://arxiv.org/pdf/2612.40665#page=29 §3.4, Proposition 3.10, Remark 3.11, Example 3.12 and Lemma 5.9
found: 2026-12-26
---

## Statement

**PROVED** in local frames. Let \(R\) be a commutative coefficient ring, \(\Phi\) an \(n\times n\) matrix, \(s\in R^n\), \(P=\det(\xi I-\Phi)\), \(A=R[\xi]/P\). Identify \(A^\vee\) with \(A\) by the coefficient of \(\xi^{n-1}\) in the reduced product. The image of the dual of \(A\to R^n,\ f\mapsto f(\Phi)s\), is the ideal whose inverse image in \(R[\xi]\) is
\[
 (P,\ (\operatorname{adj}(\xi I-\Phi)s)_1,\ldots,(\operatorname{adj}(\xi I-\Phi)s)_n).
\]
It is invariant in the ambient polynomial ring under \(\Phi\mapsto\Phi+s\psi\) for every row \(\psi\). For the geometric interpretation take a generically cyclic Higgs triple on a smooth curve in local frames. The quotient describes its Baker–Akhiezer subscheme, including nonreduced support.

## Why it works

**CHECKED.** The pairing is triangular with ones on the antidiagonal after ordering the powers appropriately. In \(A\) the adjugate \(H\) satisfies \(\xi H=\Phi H\) and has leading coefficient \(I\). Thus the top coefficient of \(\xi^jHs\) is \(\Phi^j s\). Each entry of \(Hs\) is a determinant with a column replaced by \(s\). Adding multiples of that column to others changes none of them. The full determinant changes by \(-\psi Hs\).

For an explicit collision over \(\mathbb C[[z]]\), take \(s=e_1\), \(\Phi_{21}=\Phi_{32}=z,\ \Phi_{23}=b\), other entries zero. The cyclic determinant is \(z^3\) for both \(b=0,1\). The ideals are \((z^2,z\xi,\xi^2-bz)\). At zero the maximal ideal has square zero. At one the quotient is \(\mathbb C[\xi]/(\xi^3)\). Length alone loses this distinction.

## Limits

The algebra holds without generic cyclicity, but then support need not be finite. For a differential operator with the Leibniz rule, the cyclic columns change by a unitriangular transformation under the same lift change. Substituting a derivative for \(\xi\) in a commutative adjugate is unjustified. No audit of stack representability.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested as a check on finite cyclic truncations. A block orthogonal to the chosen observable is exactly the kind of missing direction to test. Infinite Wilson transfer has no finite characteristic polynomial, and generic cyclicity supplies no uniform norm bound.
- Singular Hitchin fibers in geometric Langlands (2026-12-26) — the construction retains embedded structure when point coordinates cease to separate defects.
