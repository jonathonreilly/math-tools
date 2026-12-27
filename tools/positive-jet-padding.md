---
name: Positive Hermite interpolation on a prescribed support
does: Moves signed smooth data into a positive cone with faster decay while preserving prescribed Fourier jets.
use_when: The spectrum may cluster, the common zero mode is free, and admissible supports contain sufficiently long intervals.
kind: construction
field: Harmonic analysis
status: proved
checked: CHECKED by hand here, including multiplicities, contour bounds, tail iteration and the necessary low-frequency loss. The Artin inputs are separate.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/build/main.tex#L1775-L2391 (§6, Hermite theorem, majorant, contour and tail lemmas, prescribed mass)
found: 2026-12-27
---

## Statement

**PROVED.** Let \(J\) be finite nonempty. Put \(\|f\|_{a,j}=\max_{h\in J,\,0\le l\le j}\sup_x e^{a|x|}|\partial_x^l f(x,h)|\) and \(\hat f(z,h)=\int e^{zx}f(x,h)\,dx\). Take \(0<a<B\), smooth real \(f\) with all these \(a\)-norms finite, symmetric discrete \(\Gamma\subset\mathbb R\) with positive integer multiplicities \(m_\gamma=m_{-\gamma}\) satisfying
\[
 \sum_{\gamma\in[u,u+1]}m_\gamma\le D\log(2+|u|)\quad(u\in\mathbb R).
\]
Let \(E\) be closed and for every \(L\ge1\) contain an interval of length \(L\) centered within \(CL\) of \(T\), \(C\ge1\). There exists smooth \(P\ge0\) supported in \(E\times J\) such that \(\partial_z^l(\hat P-\hat f)(i\gamma,h)=0\) for \(\gamma\ne0,\ l<m_\gamma\). At a node \(0\) each difference may be a real constant independent of the label. For some integer \(k=k(a,B,C,D)\),
\[
 \|P(T+\cdot)\|_{B,j}\le C_j e^{a|T|}\|f\|_{a,j+k},
\]
where \(C_j\) depends on those parameters, \(j\), and a positive lower bound \(\delta\) for nonzero absolute frequencies. No other gap enters.

## Why it works

**PROVED / CHECKED.** Center at \(T=0\). Use \(b=B+4+8aC\). The following three operations fit together.

1. For each positive frequency take \(m_\gamma\) independent symmetric shifts \(\pm\pi/(2\gamma)\). Their sum \(X\) converges in mean square. Convolution with its law multiplies the transform by factors \(\cosh(\pi z/(2\gamma))^{m_\gamma}\). Each kills its two jets. With \(\sigma^2=\mathbb E X^2\), the function \(q_b(x)=e^{b(1+\sigma)}\mathbb E e^{-b\sqrt{1+(x-X)^2}}\) dominates \(e^{-b|x|}\) by Jensen. The linear and quadratic bounds for \(\log\cosh\) at low and high frequencies give derivative costs \(O_j(e^{H/\delta})\). This majorant alone needs only square summability of the shifts for finite exponential moments.
2. Pair opposite nodes in \(U(z)=\prod_\gamma((z-i\gamma)/(z-i\gamma+4(b+1)))^{m_\gamma}\). Choose horizontal cuts in \([n,n+1/2]\) by averaging \(\log^+(1/|y-\gamma|)\) over that interval. On the resulting rectangles with vertical sides \(\Re z=\pm a/2\), \(1/|U|\lesssim r_n^M,\ r_n=2+|n|\), by the local count and the summable inverse-square far tail. For each label integrate
\[
 e^{-wu_n}\hat f(w)\frac{U(w)-U(z)}{w-z}\frac{e^{(w-z)^2}}{U(w)}\frac{dw}{2\pi i}
\]
around that rectangle and multiply by \(e^{zu_n}\). Cauchy's formula modulo \(U(z)\) gives exactly the cluster's jets. Shifting the inversion line to \(\pm b\) bounds derivative \(j\) by a constant times \(e^{a|u_n|}r_n^{M+j}\sup_{\partial}|\hat f|\,e^{-b|x-u_n|}\). Take real parts and pad with a common multiple of \(q_b(x-u_n)\) using the worst label at \(j=0\). Symmetry restores the real data after summation.
3. Center in an admissible interval of length \(L_n=A+(M+5)\log r_n\). Cut off smoothly, retaining the middle half. On the discarded part the exponential bound in the \(a\)-norm contributes at most \(e^{(2aC-(b-a)/4)L_n}\le e^{-L_n}\). Integration by parts \(\max(j-1,0)\) times leaves at worst \(r_n^{-4}\). Thus the discarded sum costs \(O_j(e^{H/\delta-A})\|f\|_{a,\max(j-1,0)}\). Reapply the construction to that sum. Choose \(A\) once to halve the zeroth norm. Induction makes every derivative norm summable. Only the retained output pays \(k=\lceil M+2+(a+B)C(M+5)\rceil\) derivatives. The jet errors telescope.

**PROVED, extra normalization.** On a right half-line a positive weighted mass \(\int e^{-x/2}P\,dx\) averaged over labels can be prescribed if the common zero mode is free. Lower \(a\) below \(1/2\), move \(T\) far right to make the mass small, then add a scaled positive bump plus an interpolant of its negative. This pair is invisible to all constrained jets.

**CITED.** The grouping idea follows Hermite and Berenstein–Taylor. The analytic theorem needs no arithmetic companion. The Artin application uses §§2–5 for counting and location, and absence of the trivial type at zero. Paper I uses disjoint copies of this correction.

## Limits

**CHECKED.** A negative integral cannot be preserved by a positive replacement. Even for just \(\pm\delta\), data with real transform at most \(-1\) force \(\|P\|_{B,0}\ge(B/2)e^{B\pi/(2\delta)}\) because negative cosine requires \(|x|\ge\pi/(2\delta)\). Demanding uniform control near zero can assume the desired gap.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), failed as a uniform low-energy filter.** A positive real-time test could replace a signed one on a sparse window. Check the counting hypothesis and the preceding two-node lower bound before using it. A photon frequency tending to zero already makes the cost exponential. No sparse uniform spectrum is supplied for SU(2).
