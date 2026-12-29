---
name: Recognizing a full product of compact rank-one groups
does: Uses marginal small-ball domination and pairwise adjoint trace witnesses to rule out hidden diagonal identifications.
use_when: One has individual distribution laws after finite base change and wants a joint image theorem.
kind: rigidity
field: Compact Lie groups and arithmetic geometry
status: proved
checked: Codex checked the subgroup dimension argument, Lie algebra splitting and disconnected normalizer. Arithmetic inputs not verified.
source: https://doi.org/10.5281/zenodo.25646158 §6.1, Lemma 6.1, pp. 16–17
found: 2026-12-27
---

## Statement

**PROVED** Let \(H\) be a closed subgroup of \(\mathrm{SU}(2)^n\) with normalized Haar measure. For each projection followed by the adjoint map to \(\mathrm{SO}(3)\), suppose the pushforward \(\nu_i\) satisfies
\[
\int f\,d\nu_i\le C_i\int f\,d\mu_{\mathrm{SO}(3)}
\]
for every nonnegative continuous class function \(f\). For every pair \(i\ne j\), suppose some \(h\in H\) has different traces in the two adjoint slots. Then \(H=\mathrm{SU}(2)^n\).

## Why it works

**CHECKED** A proper closed subgroup of \(\mathrm{SO}(3)\) has dimension at most one by the cross-product bracket and connectedness of the ambient group. Test a conjugation-invariant bump equal to one on an identity ball of radius \(r\), supported within \(2r\). Ambient mass is \(O(r^3)\), subgroup mass at least of order \(r\), impossible. Thus each Lie projection is full.

The center of the joint Lie algebra projects to zero. Decompose the compact semisimple algebra into simple ideals. Each slot receives exactly one ideal, isomorphically, since distinct images commute and are ideals. If an ideal serves two slots, the connected adjoint image there is the graph of an automorphism of \(\mathrm{SO}(3)\). Every such automorphism is inner by the bracket. Its graph is self-normalizing since \(\mathrm{SO}(3)\) has trivial center. Even the disconnected image would have equal adjoint traces, contrary to the witness. Hence the Lie algebra is the full product. The ambient group is connected.

**PROVED** In the application, extension from a witness field \(K\) to a finite field extension \(L\) costs at most \([L:K]\) in this domination. Relative degree-one primes repeat at most that many times, and primes of larger relative degree up to norm \(x\) come from norms at most \(\sqrt x\). **CITED** Prime counting, single-slot laws, comparison at common primes and arithmetic density are essential. I did not verify the paper's global Tate or analytic continuation claims.

## Limits

**CHECKED** Equal Haar marginals allow the diagonal subgroup. Ordinary trace disagreement caused only by a central sign does not replace an adjoint witness. A full support statement about arbitrary probability measures is not a Haar subgroup assertion.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), failed as a decay criterion. Finite Wilson weights have full support at any finite coupling. Neither full support nor generation of the product controls correlation rates.
- **ARGUED** Joint Sato–Tate questions for additional families of motives (2026-12-27), open as a transfer. Check first for pairs related by a scalar twist, whose adjoint traces agree identically.
