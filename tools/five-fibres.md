---
name: Bounding a pencil from a few visible fibres
does: Turn small supports modulo a prime on fixed members into a uniform degree bound for every further member, even on changing test curves.
use_when: A pencil can be tested only a finite part at a time and high multiplicities are invisible modulo a prime.
kind: bound
field: Algebraic curves and birational reconstruction
status: proved
checked: CHECKED by Codex by counting degree already used at visible points, adding the common pole fibre and testing sharpness on a genus-one double cover. The four full tests variant is derived here. Transport of valuations is not certified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Bogomolov-Pop-reconstruction-theorem-September-23-2026/paper.pdf (§5, Uniform pencil support. Mod-ℓ analogue §4, Five fibers https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Reconstruction-of-Function-Fields-from-Mod-ell-Milnor-K-Theory-October-5-2026/build/sections/04-support.tex#L268-L399) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Bogomolov-Pop-reconstruction-theorem-September-23-2026/build/pencil-bound.tex#L28-L199
found: 2026-12-26
---

## Statement

**PROVED** Work over an algebraically closed field of characteristic different from a prime \(\ell\). Let \(C\) be a smooth projective integral curve of genus \(\le G\). Write a nonconstant rational function \(f=\tau^{p^r}\) with \(\tau\) separable of degree \(n\) in characteristic \(p>0\), or take \(\tau=f\) in characteristic zero. Call an order visible if \(\ell\) does not divide it. Suppose five distinct finite values \(\beta_i\) have at most \(N_i\) visible zeros of \(f-\beta_i\) each. For \(c=1-1/\ell\),
\[
 (5c-2)n\le 2G-2+\sum_i N_i .
\]
Every \(f-\beta\) has at most \(2n\) points of nonzero order modulo \(\ell^e\) for every \(e\ge1\), counting poles too. The fields, curves, functions and distinct values can vary between tests if \(G,N_i\) stay bounded.

**CHECKED** If \(N_i\) bound the full visible supports, zeros **and** poles, then for \(d\) distinct finite tests
\[
 ((d+1)c-2)n\le 2G-2+c\sum_{i=1}^{d}N_i .
\]
In particular four full tests suffice for \(\ell=2\), with \(n\le4G-4+\sum_iN_i\). Three suffice for \(\ell\ge3\).


## Why it works

**PROVED** Taking the separable part and corresponding roots of values preserves visibility at every level. In a fibre with \(v\) visible points all other multiplicities are at least \(\ell\), so its size is at most \(v+n/\ell\). **CITED** The different at a point is at least ramification index minus one even in wild characteristic. Riemann–Hurwitz bounds the sum of the resulting deficits over disjoint fibres by \(2G-2+2n\). Two fibres contain all zeros and poles of a further test.

**CHECKED** A sharper fibre size is \(v+(n-v)/\ell\) because each visible point uses at least one degree. Thus the deficit is at least \(c(n-v)\). The pole fibre contributes once. If \(v_i\) count visible zeros and \(v_\infty\) visible poles, then \(\sum v_i+v_\infty\le\sum N_i-(d-1)v_\infty\). Sum the deficits over these \(d+1\) fibres. The combination of scalar inequalities is checked in [Budgets.lean](../work/openai/b34/Budgets.lean). This uses no information about which points are poles in transported support counts.

**PROVED** For the application, retain the anchors while testing one further parameter at a time. In characteristic zero include a translate of \(0,1,\ell\) so that equal values of their differences force residue characteristic different from \(\ell\). The mod-\(\ell\) paper first deletes finitely many dependent parameters. In the completed setting distinct nonzero classes generating a noncyclic subgroup suffice at levels large enough for that parameter. If the degree-weighted supports increase with the level, any violation in their union already occurs on a finite subset at some level. No uniform starting level is needed.


## Limits

**CHECKED** For \(\ell=2\), take the quotient of a complex elliptic curve by sign and precompose with multiplication by \(m\). The quotient has four branch values, all indices two, and multiplication is étale of degree \(m^2\) (on a complex torus its kernel is the \(m\)-division grid). Thus \(n=2m^2\). Place all four branch values at finite points and four zero-only tests see nothing. Move one to infinity and three full tests see nothing. Any further unbranched finite fibre has \(2m^2\) visible zeros. This concerns the abstract support bound. It imposes no independence of the tested classes.


## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use. A bound on a few traces would require an analogue of the global ramification budget. Arbitrarily many states can hide above a fixed energy window.
