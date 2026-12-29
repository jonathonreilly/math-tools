---
name: Interior balls from a moving real graph
does: An approaching analytic family and the continuity principle yield interior balls of radius comparable to the observation scale.
use_when: A boundary scaling might collapse and only a family of real slices is known to lie inside.
kind: local-to-global
field: Analytic discs
status: proved
checked: CHECKED by Codex for the normalized derivative, perturbation scale and ball radius.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Symmetry-of-semialgebraic-bounded-domains-with-compact-quotient-September-24-2026/build/01_geometry.tex#L202-L215 (§2, continuity principle) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Symmetry-of-semialgebraic-bounded-domains-with-compact-quotient-September-24-2026/build/03_noncollapse.tex#L25-L245 (§4, disc family) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Symmetry-of-semialgebraic-bounded-domains-with-compact-quotient-September-24-2026/build/03_noncollapse.tex#L247-L308 (§4, normal slice)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(\Omega\) be open locally near \(0\in\mathbb C^k\). In a fixed neighbourhood assume that continuous families of closed analytic discs with boundary in \(\Omega\), initially contained in \(\Omega\), remain there. Suppose \(f(X,u)\) is real analytic near \((0,0)\in\mathbb R^k\times\mathbb R\), valued in \(\mathbb R^k\), with \(f(X,0)=0\) and \(X+i f(X,u)\in\Omega\) for all small \(X\) and all sufficiently small positive \(u\) uniformly. There are \(c,C,t_0>0\) and centers \(|a_t|\le Ct\) with \(B(a_t,ct)\subset\Omega\) for every \(0<t<t_0\).

## Why it works

**PROVED.** On the circle choose smooth nonnegative \(\lambda_0,\eta\) vanishing near angle zero, \(\eta\) nonzero supported strictly inside \(\{\lambda_0>0\}\). Impose on the disc \(A=X+iY\)
\[
 Y=f(X,\alpha\lambda_0+\delta)+\eta e,\qquad X(1)=b
\]
where \(1\) denotes the boundary point and \(b,e\) are real vectors. Recover the real part by harmonic conjugation normalized at \(1\). In \(W^{2,2}(S^1)\) the nonlinear term has derivative \(O(\alpha+|\delta|)\) because \(f=u\widetilde f\). Contract for small fixed \(\alpha\). With \(\delta>0\), first switch on \(\alpha\lambda_0\), then a small \(e\), where there is compact interior room. The assumed principle fills the discs.

**CHECKED.** For \(\delta=0\) the arc has \(Y=0\). The inward expansion at \(1-t\) is \(b+itD(b,e)+O(t^2)\), where \(D\) is the normalized circle integral of \(2Y/|1-e^{i\theta}|^2\). Hence \(\partial_e D=c_\eta I+O(\alpha)\), \(c_\eta>0\) the same integral with \(\eta\). Set \(b=tB,\ \delta=t^2\). After division by \(t\) the regularization costs \(O(t)\) in \(C^1(B,e)\), so the limit \(B+iD(0,e)\) has invertible derivative \(J\) at zero. On a parameter ball of radius \(r\) where the inverse-normalized derivative error is below \(1/2\), contraction gives image radius \(r/(2\|J^{-1}\|)\) before rescaling back.

## Limits

**CHECKED.** A sequence of graphs at isolated parameters does not provide the required boundary homotopy. The fixed arc and the order of choices matter. I did not check the paper's derivation of the continuity principle for singular ambient varieties or its full inverse scaling argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Real admissible link configurations do not give the required complex disc deformation.
- **ARGUED · Scaling of weakly pseudoconvex domains (2026-12-26).** Check that straightening gives \(f(X,0)=0\) throughout a common chart. Agreement only at the origin loses the contraction estimate. Untested elsewhere.
