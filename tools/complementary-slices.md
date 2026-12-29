---
name: Complementary tree traversals and a split-frequency budget
does: Place exactly one noisy gate on every active monomial and bound the cost of suppressing split row frequencies.
use_when: A polynomial test must retain a prescribed noise correlation while its decoder needs one intact character per child pair.
kind: multiscale
field: Boolean Fourier analysis
status: proved
checked: CHECKED by Codex by expanding one gate and telescoping the support excess. Downstream label extraction not verified in full.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Direct-Proof-of-Optimal-Max-Cut-Hardness-September-23-2026/paper.pdf §3 and §5, tree correlation and unsplit projection.
found: 2026-12-26
---

## Statement

PROVED · On a depth \(m\ge1\) tree with \(2s\) children per node in \(s\ge2\) pairs, let each leaf carry a sign. At each internal node output
\(\prod_g Z_{g0}\,F_v(z)\), for child signs \(Z\), \((-1)^{z_g}=Z_{g0}Z_{g1}\), and a sign table \(F_v\) on the binary \(s\)-cube. At depth \(j<m\) take a slice by following both children of one independently uniform pair at each reached ancestor. Couple two copies by independent uniform sign pairs of correlation \(r^2\) at the leaves, and, independently, uniform table bits identical off the slice and paired with correlation \(t\) on it, independently across entries, \(0<r,t<1\). For any fixed slice the root correlation is \(t r^{2d}\), \(d=s^m\).

For the projection estimate put independent uniform rows from a finite binary vector space at leaves, independent of the tables. Let \(\|f\|_2\le1\), independent of the slice choice, with row Fourier support admitting node characters such that each child pair sums to its parent character. Smooth by retaining each row with probability \(r=1-\mu/d,\ 0<\mu<1/2\), otherwise resampling it. Let \(S_v\) retain indices in which each pair at \(v\) has one zero and the parent character in the other place (both zero allowed). With uniform \(j\) and slice \(\mathcal D\),
\[
 \mathbb E\sum_{v\in\mathcal D}\|(I-S_v)T_r f\|_2^2\le s/(2e m\mu).
\]

## Why it works

CHECKED · Expand the table in Walsh characters. The prefactor leaves exactly one child per pair, so every traversal uses \(d\) leaves and meets the slice exactly once. Distinct traversals use different leaf sets. Only coincident ones survive averaging and the one shared noisy table supplies \(t\) by linearity in its bits. Parseval supplies the remaining mass.

For one index let \(N_i\) count nonzero characters on level \(i\). Every split failure costs at least one excess child above \(sN_i\), even at zero parents. Weight by the inclusion probability \(s^{-i}\) and telescope to at most \(sN_m/(md)\). Smoothing inserts \(r^{2N_m}\). Maximize \(x e^{-2\mu x}\) at \(x=1/(2\mu)\).

## Limits

The second conclusion requires the support law. For functions of the word obtained by evaluating affine leaf rows at labels, equal shifts of both rows in a pair translate its output sign, and opposite paired changes at two pairs cancel. Invariance under these shifts gives the common sum recursively. No bound on every level individually follows.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for an unrestricted character expansion. Test a trivial incoming representation with a nontrivial pair fusing to the identity. Such pairs are allowed, and a nonzero incoming representation need only propagate through one branch, so \(N_{i+1}\ge sN_i\) lacks a basis.
