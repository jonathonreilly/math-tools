---
name: Relative form bounds from squared commutators
does: Use decay under a loss process and a bound on its limiting states to dominate extensive observables uniformly by energy.
use_when: A sum of centered local observables is too large in norm but its weighted squared commutators belong to the same class.
kind: bound
field: Mathematical physics
status: proved
checked: Codex rederived the bootstrap and constants by hand. The zero-mode readout and spectral transport estimates were not fully checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Stability-of-the-Spherical-Laughlin-Gap-October-5-2026/uniform-stability-spherical-laughlin-gap.pdf §§6.3, 7.4 and 8.1–8.2, the relative bound
found: 2026-12-22
---

## Statement

**PROVED** in §8 with geometric weights. **CHECKED** abstract form. In finite dimension take \(H=\sum_y J_y^\dagger J_y\), \(\mathcal D(O)=\sum_y J_y^\dagger OJ_y-\{H,O\}/2\), \(G\ge0\). For all states evolving by the dual generator assume
\[
 E_t H\le h e^{-ct} E_0G,\qquad E_tG\le g E_0G,\quad c>0.
\]
Take a bounded family of finite decompositions \(A=\sum_x A_x\) with Hermitian terms killing \(\ker G\). Assume \(\liminf_{t\to\infty}|E_tA|\le a E_0G\). Given \(w_{xy}>0\) with \(\sup_y\sum_x w_{xy}^{-1}\le b\), require
\[
 \sum_{x,y}w_{xy}[A_x,J_y]^\dagger[A_x,J_y]
\]
to be a sum in \(d\) times the same family (or its convex hull, \(d>0\)). With \(a,b,g,h\ge0\), every member obeys \(-KG\le A\le KG\) with
\[
 K\le\left((p+\sqrt{p^2+4a})/2\right)^2,\qquad
 p=2\sqrt{b d g h}/c.
\]

## Why it works

**CHECKED.** Take the least common constant at one volume. It is finite by boundedness and support on \((\ker G)^\perp\). The derivative equals \({\rm Re}\sum_{x,y}E_t(J_y^\dagger[A_x,J_y])\). Weighted Cauchy–Schwarz bounds it by \(\sqrt{b E_tH\,dK E_tG}\). Integrate to a subsequence realizing the endpoint bound. Taking the supremum gives \(K\le a+p\sqrt K\). This is why the unknown constant can be reused with no smallness assumption.

**PROVED** implementation. In spatial dimension two use \(w=(1+\mathrm{dist})^\alpha\), \(2<\alpha<\ell-2\) for local approximation norm of order \(\ell\). One commutator factor pays the spatial decay while the other retains the order of approximation. Sum in \(y\) at fixed center \(x\). The endpoint cost uses an independent estimate linear in missing particles. The paper obtains it by replacing a nonsummable orbital weight of exponent \(1/8\) by one of exponent \(3/2\), splitting annuli at flux of order \(M^{1+1/24}\). The near part saves \(1/8-(3/2)/24=1/16\) in the power of \(M\).

## Limits

**ARGUED.** Constants must be uniform, including the endpoint and the class norm. Merely subtracting the vacuum mean need not kill the vacuum vector. In §8 a spectral filter cancels each off-diagonal ground-to-excited matrix element first. I did not check the full pinning path or flux comparison. This estimates perturbations of a controlled system.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as a perturbation test.** Compare a blocked action to a separately controlled reference in the same physical volume. First compute the squared commutator of a single centered error with the reference updates and test closure in exactly the same norm. A lost derivative per iteration or \(c\to0\) with unbounded \(p\) kills this version. A photon-blind decay assumption gives no separation.
- **ARGUED · General gap stability for local Hamiltonians (2026-12-22), untested.** Look for local cooling with defect-linear endpoint cost instead of bounding the full perturbation norm.
