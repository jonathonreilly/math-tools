---
name: From separate weighted moment fits to one embedding
does: Convert a distribution tailored to each test weight into a single low-dimensional embedding with simultaneous relative error.
use_when: Uniform moment estimates seem out of reach but weighted average errors are small for every positive weight.
kind: local-to-global
field: Metric embeddings
status: proved
checked: CHECKED by Codex, compact minimax step and a variance-sensitive strengthening of the sampling bound
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Subpolynomial-dimension-reduction-in-Lp-September-23-2026/paper.pdf §§2–3, normalized gradients and weighted moment criterion, §8 for the application
found: 2026-12-26
---

## Statement

**PROVED** Let \(n\ge2,\ 1<p<\infty\). Orient the pairs \(E\) of \(n\) distinct points in real \(L_p\) with distances \(\delta_{ij}\). Set \(V=\{((z_i-z_j)/\delta_{ij})_{ij\in E}:z\in\mathbb R^n\}\). Fix \(b,K\ge1,\ 0<\eta<1/3\). Suppose that for every strictly positive probability \(\lambda\) on \(E\) there is a random \(F\in V\), possibly depending on \(\lambda\), with
\[
 \|F\|_\infty\le K\ \text{a.s.},\qquad
 \sum_e\lambda_e\left|E|F_e|^p-b\right|\le\eta b .
\]
Then the points embed in \(\ell_p^d\) with distortion at most \(((1+3\eta)/(1-3\eta))^{1/p}\) and \(d\le\lceil C\max(1,K^{2p}/(\eta^2 b^2))\log(2n)\rceil\). Distortion allows a common rescaling.

**CHECKED by hand · Sharpening here.** Under the same assumptions one can use \(2\eta\) in place of \(3\eta\) and \(d=\lceil18K^p\log(2n)/(\eta^2 b)\rceil\).

## Why it works

**PROVED** Take the convex hull of coordinatewise \(p\)-powers of absolute values on \(V\cap[-K,K]^E\). This compact hull is precisely the set of moment vectors of bounded random gradients. If it misses the open box of radius \(2\eta b\) about \(b\mathbf1\), separation gives \(\|a\|_1=1\) with \(a\cdot(m-b\mathbf1)\ge2\eta b\) on the hull. Test \(\lambda=3|a|/4+\mathbf1/(4|E|)\). The resulting upper bound \(4\eta b/3\) contradicts separation. Independent draws and a bounded-sum tail estimate now suffice.

**CHECKED** For the improvement use the **closed** box of radius \(\eta b\). Disjoint compact convex sets have a strict separation margin. Test \((1-\epsilon)|a|+\epsilon\mathbf1/|E|\) and send \(\epsilon\) to zero, contradicting that margin. Fix the resulting common law. With \(M=K^p,\ X=|F_e|^p,\ \mu=EX\), the bound \(e^s\le1+s+s^2\) for \(|s|\le1\) gives
\[
 E e^{\pm t(X-\mu)}\le e^{t^2 M\mu},\quad 0\le t\le1/M
\]
since \(\mathrm{Var}X\le M\mu\). Take \(t=\eta/(3M)\), use \(\mu\le(1+\eta)b\), and get failure probability at most \(2\exp(-d\eta^2b/(6M))\) for error \(\eta b\) on one empirical mean. The chosen \(d\) permits a union bound. For each draw take potentials \(z_i\) with \(z_n=0\). Concatenate the potentials and divide by \((db)^{1/p}\). The empirical bounds give the asserted distortion.

## Limits

**CHECKED** Both the target moment and the cap must be independent of the tested measure. The absolute value is outside expectation and inside the weighted sum. The conclusion is existential, with no linearity required. Adapting the embedding after learning only one test measure does not suffice.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Untested. For finitely many positive boundary costs one could mix admissible witnesses after solving each weighted problem. Require that mixing preserves the desired inequalities and that the cost of sampling grows slowly enough. A cutoff-dependent cap or an uncontrolled remainder outside the finite list defeats this application.
- **ARGUED** Optimal dimension reduction in \(L_p\) (2026-12-26) · Open. Test whether \(K^p/b\) can be bounded by a power of \(\log n\) at fixed distortion. The estimate would give polylogarithmic dimension. The [ramp](truncation-ramp.md) and [two caps](stable-caps.md) yield subpolynomial dimension.
