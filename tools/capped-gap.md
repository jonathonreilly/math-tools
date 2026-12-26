---
name: Recovering a sharp logarithmic coefficient with two capped tests
does: Rule out a gap function by comparing the mass that saturates its cap with a Green bound paid by curvature.
use_when: Distance is a minimum of branches, a small gradient error spoils a linear test, and the available mass bound gains two powers of radius.
kind: rigidity
field: Geometric PDE
status: proved
checked: Codex checked both concavity tests, exceptional-set exponent, Green normalization and endpoint constant. The geometric input inequalities were not reproved.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/De-Giorgis-conjecture-in-dimension-eight-September-26-2026/article.pdf Part II §§6.3–6.5, B5–B9, rough gap estimate and incompatible coefficients
found: 2026-12-26
---

## Statement

**PROVED** Here is a sufficient abstract form of the last comparison. On a smooth \(m\)-surface with area measure \(\mu,\ m>2\), let \(\ell\ge1\) be locally a finite minimum of smooth positive branches. On the good region \(s>S\), assume \(\ell\to\infty,\ \ell=o(s)\) uniformly at infinity, and each active branch \(l\) satisfies \(\Delta l\le h+C|\nabla l|^2/s\) with a common \(h\ge0\). Let \(\mu_R\) be uniformly bounded nonnegative annular weights times \(\mu\) on this region, \(R/2<r<2R\). Allow a family of centers for \(r\). Assume the following estimates, uniform in the center.

1. For every small \(\delta>0\), on taking \(S\) sufficiently large, \(\liminf R^{-m}\mu_R(1)\ge A(m-2)-\delta\) with \(A>0\) independent of \(\delta\).
2. For \(w=\min(T,\psi(\ell))\) with \(\psi\) increasing concave, \(0\le\psi'\le L\le2,\ -\psi''/\psi'\ge C/s\) on the relevant range, suppose
\[
 R^{-m}\mu_R(w)\le L(1+\delta)A B\log R+C_{R_0,S,\psi}
                 +o(\log R)+T\eta(R_0),
\]
where \(\eta(R_0)\to0\), the other errors are independent of \(T\), and \(B>0\) is fixed.
3. For any distant point \(z\), either \(\ell(z)\le C s(z)^{1/10}\) or at \(R=s(z)\) some admissible annular weight gives mass at least \(c R^m\) to \(\ell\ge c\ell(z)\), \(c>0\) fixed.
4. For each \(\gamma>0\), on increasing \(S\), \(\mu_R(\exp(-(\kappa+\gamma)\ell))\le C_\gamma R^{m-2}\), \(\kappa>0\).

Then \(2(m-2)/\kappa\le B\). The test estimates must hold for arbitrarily large fixed \(R_0,S\) before \(R\to\infty\).

## Why it works

**CHECKED** With \(\psi=\sqrt{\ell}\), the concavity ratio is \(1/(2\ell)\). Use \(T=\sqrt{\ell(z)}\) in the third assumption. The left side is at least a fixed multiple of \(T\). Absorb \(T\eta\) after fixing \(R_0\), obtaining \(\ell=O(\log^2 s+s^{1/10})\). Thus \(\ell(\ell+1)=o(s)\), allowing \(\psi(\ell)=\ell+\log\ell\) with ratio \(1/(\ell(\ell+1))\) and derivative at most \(1+\delta\). The cap and finite minimum introduce only nonpositive singular Hessian, so the branch inequality yields \(\Delta w\le Lh\) weakly.

Take \(T=(2/\kappa-\delta)\log R\), with \((\kappa+\gamma)(2/\kappa-\delta)<2\). The fourth assumption gives mass \(O(R^{m-2+(\kappa+\gamma)(2/\kappa-\delta)})=o(R^m)\) below the cap. Hence divide by \(\log R\), take \(R\to\infty\), then \(R_0\to\infty\) and \(\delta\downarrow0\). This gives the inequality.

**PROVED** In the paper the Green bound uses a radial source \(R^{-m}F(r/R)\), \(F\ge0\) smooth supported in \((1/2,2)\), positive near 1 and \(\int t^{m-1}F(t)\,dt=m-2\). Integrate the radial Laplace equation inward with zero data and derivative at \(2R\). Its nonnegative solution is bounded by \(r^{2-m}\) by the normalization. Bound the geometric tail by the cap, the fixed collars by the uncapped gap. The neighboring foot map has at most two preimages, in addition to the source contribution. [Normal derivative control](even-source.md) and the stability test with the Hardy weight give \(B=3c_*(m-2)^2/4,\ \kappa=\sqrt2\). The necessary condition becomes \(\sqrt2\le3c_*(m-2)/4\), impossible through \(m=6\) for \(c_*<\sqrt2/3\).

## Limits

The first test needs the patch in assumption 3. An average alone cannot control isolated large values. Cap-dependent little-oh errors would not justify the chosen order of limits. I did not audit the regular charts, Harnack propagation or all cutoff estimates establishing these premises.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use seen. A multiscale defect would need both a lower point-to-patch estimate and an independently normalized upper coefficient. The two-state example in [tripled slabs](tripled-slabs.md) defeats any inference from finitely many small increments alone. The more immediate application is rigidity of other stable multilayer phase transitions.
