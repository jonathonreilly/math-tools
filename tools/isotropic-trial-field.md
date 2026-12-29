---
name: "Centering nonlinear trial fields at isotropic covariance"
does: "Choose translation and determinant-unconstrained shape simultaneously so all trial components have equal norm and zero cross moments."
use_when: "Normalizing trial functions individually would destroy a trace identity."
kind: construction
field: "Spectral geometry"
status: proved
checked: "CHECKED by Codex. Checked the rank-one boundary test and generalized the dimension under explicit convexity assumptions."
source: "https://hexagonmath.org/2612.07425v1 §3, centring theorem and reduced energy proposition"
found: 2026-12-28
---

## Statement

**PROVED** in dimension four for the paper's radial Bessel field with ground-state weight. **CHECKED** following version of its proof. Let \(n\ge2\), \(\mu\) a compactly supported probability measure in \(\mathbb R^n\) giving positive mass to every nonempty open subset of some open ball. Take \(F(y)=\nabla\Phi(y)=h(|y|)y\), \(h>0\) continuous, \(\Phi\) convex \(C^2\), with \(\xi^t D^2\Phi(y)\xi>0\) when \(y\notin\mathbb R\xi,\ \xi\ne0\). For any \(\sigma>0\) there are \(S\succ0,\ \mathrm{tr}S=n\), and \(b\) such that \(f(x)=F(\sigma S^{1/2}x-b)\) satisfies
\(\int f\,d\mu=0,\ \int ff^t\,d\mu=M I,\ M>0\).
Thus any trace-free quadratic form in \(f\) can be added to an integrand without changing its mean.

## Why it works

**CHECKED.** For \(S\ge\epsilon I\) of trace \(n\) minimize the average of \(\Phi\) over translations. The Hessian is positive by the ball hypothesis. The radial derivative points outward for \(|b|>\sigma\sqrt n\sup|x|\), giving a unique continuous center. Let \(Z\) be the trace-free covariance. Apply **CITED** Brouwer to the metric projection of \(S-Z\) onto this compact convex slice. At a fixed point \(\langle Z,Y-S\rangle\ge0\) throughout the slice. Take a convergent subsequence as \(\epsilon\downarrow0\), testing with \((1-\epsilon)Y+\epsilon I\).

If \(S\xi=0\) for a unit vector, centering and \(h>0\) force \(\xi\cdot b=0\), hence \(\xi\cdot f=0\). Testing \(Y=n\xi\xi^t\) now gives \(0\le-\int|S^{1/2}f|^2\), impossible on a ball because \(S\ne0\). In the interior both tangent signs are allowed, so \(Z=0\).

## Limits

For singular measures supported in a lower-dimensional affine plane the conclusion can fail. This gives no quantitative lower bound on the smallest shape eigenvalue. The Bessel profile inequalities and computer certificates were not independently checked.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** Whitening a fixed set of smeared observables leaves a possible blind orthogonal complement. Test by adjoining an independent slow field. All moments here are unchanged. No current route to the full Wilson trace.
