---
name: Summing stars before estimating signed graph densities
does: Extracts a positive variance and even-cycle term from an expansion with indefinite star terms.
use_when: An edge perturbation has small operator norm but large pointwise values.
kind: bound
field: Graph limits
status: proved
checked: Codex checked the moment sum and nonstar remainder in the isolated-cycle case
source: https://hexagonmath.org/2612.05846v1 §4.1–4.2, Lemma 4.1 (9–11)
found: 2026-12-22
---

## Statement

PROVED · Here is the isolated even-cycle case of the expansion. Take a fixed finite simple \(F=A\cup B\) with disjoint edge sets, \(m=a+b\) edges, and exactly one cycle of length at most \(2\ell+1\), of even length \(\ell\ge4\), in \(B\) away from \(V(A)\). For a graphon \(Z\) of mean \(s\ge1/4\), put \(U=Z-s\), \(T\) its integral operator, \(\lambda=\|T\|_{2\to2}, d=T1,V=\int d^2,P=\mathrm{tr}(T^\ell)\). Write \(t\) for the integral of the product of edge kernels over independent uniform vertices. Then
\[
 t(F,Z)-s^b t(A,Z)\ge s^{m-\ell}P+s^{m-2}V-O_F(\lambda(V+P)).
\]

## Why it works

CHECKED · Only subsets touching \(B\) remain. With \(\mu_i=\int(1+d/s)^i\), stars at \(v\) sum to \(s^m(\mu_{\deg_F v}-\mu_{\deg_A v})\), extending the degrees by zero. Single edges vanish. Successive differences integrate \((y-1)(y^i-1)\ge0\) for \(y=1+d/s\). A cycle vertex alone pays \(s^{m-2}V\).

A connected term of diameter above \(\ell\) contains an induced path giving \(\lambda^{\ell+1}\le\lambda P\) by conditioning off it. Otherwise a breadth-first tree permits at most one extra edge. A nonstar tree gives \(\lambda V\) by integrating two end leaves. Attachments to two cycle vertices give the same bound along a shortest arc. One attachment pairs a function of norm at most \(\sqrt V\) with a rooted cycle of norm at most \(\|T^{\ell-1}\|_{HS}\le\lambda\sqrt P\) by row Cauchy–Schwarz. Disconnected terms multiply, gaining another small factor.

## Limits

The constant counts subsets of a fixed graph. Odd short cycles need separate cancellation in the full paper. I did not verify the far-from-constant argument globally.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Untested. Sum all incidents of a centered plaquette interaction before taking absolute values. Reject if Haar conditioning gives several independent boundary invariants instead of moments of one nonnegative variable, or if the subset constant grows with the cutoff.
- Sidorenko's conjecture · ARGUED · A local positivity test for sparse bipartite motifs with isolated shortest cycles.
