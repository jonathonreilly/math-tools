---
name: Two truncation levels for a stable random vector
does: Restore a clipped stable vector to a subspace with controlled average error in its critical moments.
use_when: Below exponent two the common marginal has an infinite target moment, yet clipping leaves a finite quadratic budget.
kind: comparison
field: Probability and metric embeddings
status: proved
checked: CHECKED by Codex, Poisson annuli, one-jump lower bound and both error powers
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Subpolynomial-dimension-reduction-in-Lp-September-23-2026/paper.pdf §§5–6, common marginal and projection after clipping
found: 2026-12-26
---

## Statement

**PROVED** Let \(1<p<2\), \(E\) a finite nonempty index set, \(V\subseteq\mathbb R^E\) a linear subspace and \(g(t)\in V,\ 1\le t\le m\), with \(\sum_t|g_e(t)|^p=1\) for every \(e\). Let \(P\) be the orthogonal projection onto \(V\) in \(\ell^2(\sigma)\) for a positive probability \(\sigma\), with maximum absolute row sum at most \(H\ge1\). For \(T\ge2H,\ a=T/H\) there is a random \(F\in V\) satisfying
\[
 \|F\|_\infty\le HT,\qquad
 \sum_e\sigma_e\left|E|F_e|^p-b\right|\le C_p H^{2-p},\qquad
 b=E\min(|Y_e|,a)^p\ge c_p\log a ,
\]
where the marginal of \(Y_e\) below depends only on \(p\). Thus \(b\) is independent of the choice of \(P,\sigma\) for fixed \(H,T\).

## Why it works

**CHECKED** Put \(v(r,t)=rg(t)\) with intensity \(p r^{-p-1}\,dr\) on each copy of the positive half-line. The image intensity under each \(|v_e|\) off zero is \(p u^{-p-1}du\). Take a Poisson sum of \(v\) with independent symmetric signs, separately above sup norm one and on successive dyadic annuli below it. The large part has finite intensity, and the small part converges in \(L^2\) since the coordinate variances sum to at most \(p/(2-p)\). The resulting \(Y\) lies in \(V\). The characteristic exponent on each coordinate is \(p\int_0^\infty(\cos(su)-1)u^{-p-1}du\).

For \(t\ge1\), jumps of coordinate magnitude above \(t\) have mean count \(t^{-p}\). Exactly one jump gives probability at least \(e^{-1}t^{-p}/2\) of exceeding \(t\) in absolute value, since one sign works regardless of the remainder. Chebyshev on the remainder of variance \(pt^{2-p}/(2-p)\) gives the matching upper order. The common capped moment thus grows logarithmically.

Clip each coordinate at \(\pm T\), then put \(F=P[Y]_T\). Since \(PY=Y\), integrating the tails gives \(E|Y_e-F_e|\lesssim_p HT^{1-p}\) on each row. Orthogonality gives \(\sum\sigma_e E|F_e|^2\lesssim_p T^{2-p}\). Compare capped powers at the **lower** level \(a\) with Lipschitz constant \(pa^{p-1}\). Above \(a\), use \(0\le |x|^p-\min(|x|,a)^p\le a^{p-2}|x|^2\). The two costs \(H(a/T)^{p-1}\) and \((T/a)^{2-p}\) balance at \(a=T/H\).

## Limits

**CHECKED** At \(p=1\) the integrated clipping error diverges and at \(p=2\) the small-jump variance diverges. The estimate for the upper tail is weighted, not uniform in \(e\). Choosing \(T=\exp(A_{p,\eta}H^{2-p})\) gives relative error at most \(\eta/2\) for sufficiently large \(A_{p,\eta}\) and \(H\). This is costly when the cap itself matters.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use. Finite moments for bounded Wilson characters provide neither the common stable law nor an admissible projection of this form.
- **PROVED** Dimension reduction (2026-12-26) · Apply [row-reweighting](row-reweighting.md) to normalized pair differences. The loss from \(\lambda\le2\sigma\) is at most two. Then [weighted-gradients](weighted-gradients.md) gives \(d\le\exp(C_{p,D}(\log n)^{2-p})\) for each fixed distortion \(D>1\). For general \(L_p\) first express the vector of pairwise \(p\)-powers as a mixture of scalar distance vectors normalized to sum one, with mixing density proportional to the sum before normalization. **CITED** Carathéodory needs at most \(\binom n2\) terms on this hyperplane, giving exact finite coordinates by absorbing the weights to power \(1/p\).
