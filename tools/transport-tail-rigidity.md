---
name: Transverse rigidity by testing Fourier tails
does: A bounded flow eigenfunction on a triangle double has zero transverse derivative and finite total horizontal energy on the regular surface.
use_when: A one-sided projection leaves a finite boundary term but the natural test derivative is only a distribution.
kind: rigidity
field: Billiard dynamics
status: proved
checked: Codex by hand, averaged endpoints, order of limits and sharp factor 1/4
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weak-mixing-of-triangular-billiards-with-an-irrational-angle-October-5-2026/weak-mixing-triangular-billiards.pdf §§2–5, transverse rigidity proposition and proof and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ergodicity-of-triangular-billiards-with-an-irrational-angle-September-25-2026/Ergodicity-of-triangular-billiards-with-an-irrational-angle-September-25-2026.pdf §§3, 5–6, invariant case
found: 2026-12-22
---

## Statement

**PROVED.** On the oriented double of any nondegenerate Euclidean triangle with vertices removed, let \(\Psi_t\) be geodesic flow on the unit tangent bundle with probability Liouville measure. In flat coordinates \(v=(\cos\theta,\sin\theta)\), \(X=v\cdot\nabla\), \(Y=v^\perp\cdot\nabla\) with \(v^\perp=(-\sin\theta,\cos\theta)\). If \(f\in L^\infty\) and \(f\circ\Psi_t=e^{i\lambda t}f\) in \(L^2\) for every real \(t\), \(\lambda\) real, then
\[
 \nabla f\in L^2,\quad Yf=0,\quad Xf=i\lambda f,\quad
 \|\nabla f\|_2^2=\lambda^2\|f\|_2^2.
\]
All derivatives are on the regular part. Neither a vertex trace nor irrationality is assumed.

## Why it works

**PROVED.** Write \(P_j f=f_j e^{ij\theta}\), \(d=(\partial_x-i\partial_y)/2\), \(\bar d=\overline d\) on coefficients of the operator. The [localized estimate](localized-mode-energy.md) bounds each coefficient gradient separately. For \(A=X-i\lambda\), let \(U=\sum_{j\ge m}P_j f\). Then
\[
 AU=B=b e^{i(m-1)\theta}-a e^{im\theta},\qquad b=\bar d f_m,\quad a=d f_{m-1}.
\]
Upper endpoints escape weakly to zero by their bounded norms and diverging frequencies. At \(\lambda=0\) the earlier paper instead takes \(m,m+2,\ldots\), leaving only \(b\).

**CHECKED.** To pair \(B\) with \(Yf\), keep starts \(G\) whose whole segment of length \(T=s/\epsilon\) stays farther than \(L\epsilon\) from tips, with \(L\) large enough for radius-\(\epsilon\) flat convolution. A time mesh costs \(O((T/\epsilon+2)\epsilon^2)=O(s+\epsilon^2)\) discarded measure. Put \(q=f\mathbf1_G\), average \(e^{i\lambda t}q\circ\Psi_{-t}\) over \([0,T]\), then smooth spatially by that radial convolution to obtain \(w\). Before smoothing, applying \(A\) gives exactly \((q-e^{i\lambda T}q\circ\Psi_{-T})/T\) by differentiation against tests. This avoids differentiating \(G\). Clearance permits extension by zero.

At fixed \(s\), \(Aw=O_{L^2}(1/T)\) and \(YAw=O_{L^2}(1/s)\), so \(YAw\rightharpoonup0\) by density. Since \([X,Y]=0\), \(\langle B,Yw\rangle=-\langle U,YAw\rangle\to0\). Finite angular truncations justify the test. The localized estimate on all of \(M\) gives bounded gradients for the four relevant modes at fixed \(s\). A weak limit \(h_s\) solves \(Ah_s=0\), has the original sup bound and lies within \(O(\sqrt{s})\) in \(L^2\) of \(f\). Reapply the **exact** local estimate to \(h_s\) before sending \(s\) to zero. This removes the \(1/s\) loss and proves \(\langle B,(P_{m-1}+P_m)Yf\rangle=0\).

**CHECKED.** The two test coefficients are \(-\lambda f_{m-1}-2ib,\lambda f_m+2ia\). Hence \(2(\|b\|^2+\|a\|^2)\le|\lambda|\sqrt{\|b\|^2+\|a\|^2}\sqrt{\|f_{m-1}\|^2+\|f_m\|^2}\). Square after division when nonzero. Summing the resulting \(1/4\) bound and using \(|\nabla u|^2=2(|du|^2+|\bar d u|^2)\) leaves exactly \(\lambda^2\|f\|^2\), exhausted by \(Xf\).

## Limits

**PROVED.** For the folded billiard, local plane waves \(c(v)e^{i\lambda x\cdot v}\) match across sides. Two reflections at an irrational vertex force \(c\) constant by rotation. The offset of the third side then forces \(\lambda=0\) for a nonzero wave. **CHECKED.** This argument controls exact eigenfunctions. There is no quantitative bound for quasimodes or continuous spectrum. I did not replay the global construction of the flow in Lean.

## Tried on

- **CHECKED • Yang–Mills (2026-12-22, failed as a gap test).** Even eliminating every nonvacuum eigenvector allows a vacuum direct summed with multiplication by \(x\) on \(L^2(0,1)\). Unit vectors supported on \((0,\delta)\) have time-\(\tau\) expectation at least \(e^{-\tau\delta}\). Any quantitative variant must control approximate vectors uniformly.
- **ARGUED • Mixing of irrational polygons (2026-12-22, open).** Start with the finite endpoint pairing and estimate it for approximate eigenfunctions. The first obstacle is the \(T\)-fold accumulation of the defect.
