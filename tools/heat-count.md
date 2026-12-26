---
name: Low-energy counting by positive heat polynomials
does: Turn approximate heat-trace multiplication below a two-excitation threshold into a linear state count and finite mass support.
use_when: Heat traces are accurate on an increasing time window while individual eigenvalues may move with the cutoff.
kind: counting
field: Transfer spectra and quantum field theory
status: proved
checked: CHECKED polynomial leakage, degree cost, dyadic summability and momentum packing by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Isolated-Particle-Pole-for-the-Two-Dimensional-O3-Spin-Field-October-4-2026/o3-particle-pole.pdf §§6–7, polynomial cutoff and mass support
found: 2026-12-22
---

## Statement

**PROVED.** Use the following sufficient form of the counting argument. At each sufficiently large dyadic width \(w\) and cutoff \(N\), take a discrete nonnegative energy multiset with one vacuum and heat trace \(R_{N,w}(t)=\sum e^{-tE}\). Write \(n_{N,w}(u)=\#\{E\le u\}\). Fix \(0<u_0<u_1<2g\). With \(D=\lfloor\sqrt w\rfloor,\ t_0=\lfloor\sqrt D\rfloor\), assume uniformly for integer \(t_0\le t\le D\)
\[
 R_{N,w}(t_0)\le C,\quad
 |R_{N,2w}(t)-R_{N,w}(t)^2|\le C e^{-cw},\quad E>0\ \Longrightarrow\ E\ge g .
\]
Constants are fixed, \(c>0\). For each width these need only hold for all sufficiently large \(N\) depending on \(w\). Then \(\limsup_N n_{N,w}(u_0)\le C' w\). The paper uses \(u_0=3m_*/2,\ u_1=13m_*/8,\ g=7m_*/8\) with \(m_*\) the bottom of the spin mass support.

## Why it works

**CHECKED.** Put \(b=D^{-1/8}\), \(j=\lceil D e^{-(y+b/2)}\rceil\), \(u_0\le y\le u_1\). Test at \(x=e^{-E}\) with \(Q(x)=P(\mathrm{Bin}(D,x)\ge j)\). It lies in \([0,1]\), has degrees in \([t_0,D]\) and coefficient absolute sum at most \(\sum_k {D\choose k}2^{D-k}=3^D\). **CITED** Hoeffding gives error \(O(e^{-c'Db^2})\) on \(E\le y\) or \(E\ge y+b\). On the high side retain an additional factor \(e^{-t_0E}\) by reducing \(c'\). For bounded energies this costs \(e^{O(\sqrt D)}\), and beyond a sufficiently large fixed energy use \(Q\le2^D e^{-jE}\), \(j\gtrsim D\). Without this factor infinitely many high levels could break the estimate.

The trace error \(3^D Ce^{-cw}\) is negligible. For the product trace, below \(y+b<2g\) one member of every pair is the vacuum. Thus
\[
 n_{N,2w}(y)\le2(1+Ce^{-c'D^{3/4}})n_{N,w}(y+b).
\]
Both shifts and relative errors are dyadically summable. Start far enough out, iterate backwards at fixed target width, then take the cutoff limsup. At the fixed base use \(e^{t_0u_1}R(t_0)\).

**PROVED · Application.** If each finite list of \(J\) distinct supported masses forces \(J\) disjoint positive spectral windows below \(u_0\) at each of at least \(c_0w\) orthogonal momenta, then \(J\le C'/c_0\). In §7 the windows surround the graphs \(e^{-\sqrt{p^2+\mu^2}}\) on a common small momentum interval. Positive smeared weights, compactness and uniform weak comparison on that interval suffice. The minimum weight may depend on the list, the momentum interval must not. A locally finite positive mass measure then has an isolated atom at the bottom if the counted interval starts there.

## Limits

**CITED** uniform trace and moment inputs from the continuum companion, plus a separate visibility argument in §5. I did not check that full chain. A polynomially small error need not survive the coefficient cost. Pointwise convergence at fixed momentum does not give uniform packing.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), downstream only.** No direct use for creating the first gap. For the isolated glueball question, test factorization under doubling one spatial direction with the other lengths fixed. A spectator-volume error larger than \(3^{-D}\) or no lower bound on the two-particle threshold blocks the argument. A three-dimensional momentum count would need a volume-order upper bound.
