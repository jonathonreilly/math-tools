---
name: Preserving finite power relations on curves of fixed genus
does: Reduce a finite collection of power tests and weighted divisor counts to a single curve whose genus is independent of the tests.
use_when: Taking an arbitrary section can split a cover or merge zeros, and the degree of the input functions is unbounded.
kind: local-to-global
field: Birational geometry and valuation theory
status: proved
checked: CHECKED by Codex via the joint-cover degree and the orders of the two finite kernels, including nonfree subgroups. Spreading and the valuation correspondence were not independently verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Bogomolov-Pop-reconstruction-theorem-September-23-2026/paper.pdf (§4, Finite tests on residual curves. See also mod-ℓ §4 https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Reconstruction-of-Function-Fields-from-Mod-ell-Milnor-K-Theory-October-5-2026/build/sections/04-support.tex#L105-L265) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Bogomolov-Pop-reconstruction-theorem-September-23-2026/build/residual-tests.tex#L1-L238
found: 2026-12-26
---

## Statement

**PROVED** Let \(X\subset\mathbb P^N_l\) be normal, integral and projective of dimension \(d\ge2\), with \(l\) algebraically closed of characteristic different from a prime \(\ell\). Put \(L=l(X)\). Given \(q=\ell^e,\ e\ge1\), and finitely many \(g_j\in L^\times,\ 1\le j\le r\), there is a valuation \(w\) with \(w(g_j)=0\), residue constants \(\lambda=lw\) an algebraic closure of a finite field of characteristic different from \(\ell\), and \(Lw=\lambda(C)\). Here \(C\) is a smooth projective integral curve of genus fixed by \(X\) and its embedding. The value group modulo constant values is free abelian of rank \(d-1\). For every \(n\in(\mathbb Z/q)^r\),
\[
 \prod_j g_j^{n_j}\in L^{\times q}
 \quad\Longleftrightarrow\quad
 \prod_j\bar g_j^{n_j}\in\lambda(C)^{\times q}.
\]
For each \(j\) and \(m>1\) dividing \(q\), the number of points with order of \(\bar g_j\) nonzero modulo \(m\) is exactly
\(\sum_{D:\,m\nmid\operatorname{ord}_D g_j}\deg_X D\), summed over prime divisors.


## Why it works

**PROVED** Off the divisors take the *simultaneous* cover \(T_j^q=g_j\). **CITED** By Kummer theory each connected component has degree \(|H|\), with \(H\) the subgroup the \(g_j\) generate modulo powers. Spread out the components, their degrees, the Hilbert polynomial and the local unit times parameter identities away from codimension two. Specialize at a good closed point. A valuation on constants with this centre, followed by a Gauss extension, realizes the good fibre. Preserving the degree of a separating primitive element forces residue degree equal to the extension degree by the valuation inequality.

**PROVED** Cut by \(d-1\) general hyperplanes, keeping each covering component integral. In the square of the hyperplane incidence, pairs mapping to the same point have dimension at most \(a+N-1<2a+N-2\) for a quasi-finite source of dimension \(a\ge2\). Thus they cannot split the general section. Transversality gives \(\deg D\) separate points per divisor and preserves its orders. The hyperplane exact sequence fixes the curve polynomial as \(\Delta^{d-1}P_X\), where \(\Delta P(n)=P(n)-P(n-1)\). Compose with the successive flag valuations.

**CHECKED** Any old relation specializes because its root has value zero by torsion-freeness. Both kernels have order \(q^r/|H|\), since a restricted component still has degree \(|H|\). Containment implies equality even for \(q\) composite. Testing only individual orders could miss relations between different generators.


## Limits

Choose the flag after the finite list. On \(\mathbb P^2\), the ratio of an equation of a preassigned line to an independent linear form is already a bad input for restriction to that line. The number of conditions and the cover degree may grow. Only the genus is uniform. The valuation may be nontrivial on constants.


## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use. The analogous need is to preserve many tests at bounded cost, but equality of finite kernel orders gives no control of errors in a transfer operator.
