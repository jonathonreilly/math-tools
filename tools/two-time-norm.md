---
name: A stable norm from a two-sided resolvent integral
does: Bounds a nonorthogonal stable projection and a contractive norm after a rank-one change of generator.
use_when: A growth direction shifts under modulation and bounding the old and new projections separately is expensive.
kind: decay-and-gaps
field: Semigroup theory and nonlinear PDE
status: proved
checked: Codex checked the graph estimate, the opposite-time bound and the energy derivative by hand. No spectral enclosures checked.
source: https://doi.org/10.5281/zenodo.25648978 §4, pp. 25–26
found: 2026-12-26
---

## Statement

**PROVED** with numerical constants in §4. **CHECKED** parameter form. On a Hilbert space let \(B=L+gI,\ g>0\), generate a strongly continuous semigroup with \(\|e^{tB}\|\le e^{at}\), \(a>0\), \(t\ge0\). Let \(P\) be its commuting stable projection, with a finite-dimensional complementary group. Write \(E_\pm(y)=\int_{\pm t>0}\|e^{tB}y\|^2dt\) on the respective subspaces. Suppose
\[
 E_+(Px)+E_-((I-P)x)\le C\|x\|^2 .
\]
For a perturbed generator \(N\) suppose a commuting projection \(Q\) satisfies \(PQ=P,\ QP=Q,\ Pe^{tN}=e^{tL}P\), and \(\|(Q-I)y\|\le h\sqrt{E_+(y)}\) on \(PX\). Choose \(A>1,\ D\ge\max(4Aa,Ah^2/(A-1))\), \(D>0\). On \(QX\) put
\[
 |z|_s^2=A\|Pz\|^2+D E_+(Pz).
\]
Then \(\|z\|\le |z|_s,\ |Qx|_s^2\le(2A+DC)\|x\|^2,\ |e^{tN}z|_s\le e^{-gt}|z|_s\).

## Why it works

**CHECKED.** Backwards evolution costs at least \(\|e^{-tB}w\|\ge e^{-at}\|w\|\) on the complement. Thus \(A\|Px\|^2\le2A\|x\|^2+4Aa E_-((I-P)x)\). Both energies now fit a single budget. Use \(z=QPz\) and weighted Young for the lower norm bound. Translating \(E_+\) loses exactly the integral over the elapsed interval, while the squared norm grows at differential rate at most \(2a\) times itself. Hence the shifted norm decreases.

**PROVED** source mechanism. Shift the inverse Laplace line past the unstable poles. If the strip has only those poles, the horizontal ends vanish against smooth time tests and the line resolvent has squared \(L^2(d\tau/(2\pi))\) bound \(C\|x\|^2\), the inverse transform equals the forward stable trajectory and the negative backward unstable trajectory on disjoint half-lines. Plancherel gives the joint budget. For a graph term \(-u\psi(1-L|_{PX})^{-1}y\), Cauchy–Schwarz in the Laplace integral gives \(h=\|u\|\|\psi\|/\sqrt{2(1+g)}\).

## Limits

This prices a splitting already established. Spectral location alone gives no such resolvent integral for a general nonnormal generator.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), no direct use.** A nonnormal linearization of a blocking step might benefit, but the physical transfer operator is self-adjoint and the assumed stable budget already demands dynamical information.
- **ARGUED · Dissipative CCF blowup above the paper's range (2026-12-26), untested.** Check the scale exponent \(1-\alpha(1+\lambda)\) first. A nonpositive value defeats small decaying dissipation for that profile.
