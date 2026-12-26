---
name: Axial tangents and reversed strip tests
does: Force bilinear multiplier blowup on both sides of exponent two by fixing one input across many directions.
use_when: A sharp joint frequency cutoff has an arc of tangent normals that move only one input.
kind: counterexample
field: Harmonic analysis
status: proved
checked: CHECKED by hand here, the strip area and multiplicity argument, sign selection and weak-norm powers.
source: https://arxiv.org/pdf/2612.39957 Lemma 2.2, Lemmas 3.1–3.4 and Theorems 3.5–3.6, pp. 14–21
found: 2026-12-26
---

## Statement

**PROVED.** For \(n\ge2\) and measurable bounded symbol \(m\) let
\[
 T_m(f,g)(x)=\iint m(\xi,\eta)\hat f(\xi)\hat g(\eta)e^{2\pi i x\cdot(\xi+\eta)}\,d\xi d\eta .
\]
Let \(1\le p_1,p_2\le\infty,\ 1/p=1/p_1+1/p_2\). For an open set \(\Omega\) of finite measure suppose the directions \(u\) realized by outward normals \((u,0)\) at smooth \(C^1\) points \((a_u,b_0)\), with the **same** \(b_0\), are dense along a nontrivial great-circle arc (the closure contains the arc). Then \(T_{\mathbf1_\Omega}\) fails restricted weak type for \(p_1\ne2\), hence also strong type. Here restricted weak type would bound the weak \(L^p\) norm on two indicators by a constant times their support measures to powers \(1/p_i\). For the unit ball even the remaining strong \(2,2\to1\) bound fails.

For \(M\ge1\), \(|m_\tau|\le M\) agreeing with the unit ball outside \(\big||\xi|^2+|\eta|^2-1\big|\le M\tau\), the weak and restricted weak constants are at least
\(c_{n,p_1,p_2,M}(\log(1/\tau))^{\max_i|1/2-1/p_i|}\) for sufficiently small \(\tau>0\).

## Why it works

**PROVED.** Dilate and modulate near finitely many axial contacts. The symbols tend pointwise off tangent planes to half-spaces. Integrable Fourier data give uniform convergence of outputs to \(P_u f\cdot g\), where \(P_u\) projects to negative directional frequencies. The common modulation of \(g\) makes one randomized first input possible. An affine change fits the slopes into the arc.

**CHECKED.** For binary strings of length \(k\), use the lines \(y=\sum_i b_i2^{-i}(t-i/k)\), strips of half-width \(r=2^{-k-2}\) on \(2<t<3\), and half that width on \(0<t<1\). The first differing digit separates the far strips by at least \(2^{-k}\) in center height. On the near side grouping by the first \(\lfloor kt\rfloor\) digits bounds union area by \(O(1/k)\). Total area with multiplicity is \(1/4\), and pair intersections cost at most \(2r^2/|\Delta\text{slope}|\), giving second moment \(O(k)\). Thus multiplicity is \(\gtrsim k\) on area \(\gtrsim1/k\).

Project smooth far bumps along their lines. The one-dimensional Hilbert kernel has one sign and bounded distance on the near patches. Choose \(g\) covering those patches. Random signs give size \(\gtrsim\sqrt k\) on area \(\gtrsim1/k\) for some signs by the fourth-moment bound and Paley–Zygmund. The norm ratio grows like \(k^{1/2-1/p_1}\). Reverse the strips and cover the far side with \(g\). The first input now has support \(O(1/k)\) and bounded expected squared \(L^2\) norm. Markov's inequality retains signs with bounded norm and output of order one on fixed area, gaining \(k^{1/p_1-1/2}\) for \(p_1<2\). The diagonal tangent instead projects \(fg\), producing a nonintegrable inverse-distance tail at \(p=1\).

## Limits

**ARGUED.** The reversed test uses an extension from indicators to \(L^2\) functions on small support, via the paper's (2.6). I did not audit that extension, all quantitative remainder bounds or torus transference. At \(2,2\) the displayed logarithmic power is zero. The theorem does not settle restricted weak type there.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested obstruction.** Test sharp joint momentum truncations on a commuting linearized sector. If the required bilinear norm specializes to this one, a cutoff-independent estimate fails already there. A smooth heat weight avoids the sharp tangent premise.
