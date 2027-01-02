---
name: Logarithmic amplification by almost-period sets
does: Forces a logarithmic factor in Fourier projection leakage for two arbitrary measurable sets.
use_when: One uncertainty bound gives surface order but both spatial and frequency boundaries can be rough.
kind: multiscale
field: Fourier analysis and free fermions
status: proved
checked: CHECKED here, dyadic dichotomy, lattice modifications and improved Euclidean numerical constant
source: https://mathpreprints.org/LGNTM.BGFFC/v2.pdf §§2–4, Lemmas 2.1 and 3.1, Proposition 3.2, pp. 5–7
found: 2026-12-26
---

## Statement

PROVED. Let \(A,B\subset\mathbf R^d,\ d\ge1\), have positive finite Lebesgue measure. Use \(\widehat f(p)=\int e^{-ipx}f(x)\,dx\). For spatial projection \(P_A\), frequency projection \(Q_B\) and \(T=P_AQ_BP_A\), put \(X=(2\pi)^{-d}|A||B|\). Then \(V=\mathrm{Tr}(T-T^2)\ge X/32\) for \(X\le1\), and \(V\ge c_d X^{1-1/d}\log(2+X)\) for \(X\ge1\) with \(c_d>0\) independent of the sets. For \(X\ge16\) one can replace \(c_d\log(2+X)\) by \(2^{-3(d+1)}\log_2 X/(512d\,48^{1/d})\).

CHECKED sharpening. In Euclidean space \(32^{1/d}\) suffices in place of \(48^{1/d}\). PROVED lattice form. For a nonempty finite \(A\subset\mathbf Z^d\) and measurable \(B\) of positive measure in the frequency torus of volume \((2\pi)^d\), replace \(B\) by its complement if larger than half the torus. This leaves \(V\) invariant. Assume \(B\) is still of positive measure. Use counting measure for \(A\), Lebesgue measure for \(B\) and the same \(X\). The estimates hold with effective dimension 1 in the powers of \(X\) and the displayed paper constant, for every lattice dimension.

## Why it works

CHECKED mechanism. Set \(\phi_E(h)=|E\setminus(E+h)|\), \(S_E(t)=\{\phi_E\le t\}\). Overlap integrates to \(|E|^2\), so \(|S_E(|E|/2)|\le2|E|\). Subadditivity and Brunn–Minkowski give \(|S_E(2^{-j-1}|E|)|\le2^{1-dj}|E|\). The kernel formula gives \((2\pi)^{2d}V=\int|\widehat{1_B}|^2\phi_A\).

Take \(t_j=2^{-j-1}|A|,\ \sigma_j=|S_A(t_j)|,\ a_j=\sigma_j/\sigma_{j+1}\), and \(s=(1-\phi_A/t_j)_+\). Then \(\|s\|_2^2\ge\sigma_{j+1}/4,\ \|s\|_1\le\sigma_j\). At most half its Fourier energy can lie on \(S_B(\epsilon)\) for
\(\epsilon=(|B|/4)\min(2,[(2\pi)^d\|s\|_2^2/(4|B|\|s\|_1^2)]^{1/d})\)
by the same volume bound and \(|\hat s|\le\|s\|_1\). Plancherel gives
\(\int|\widehat{1_B}(h)|^2\|s-s(\cdot-h)\|_2^2dh=2\int|\hat s|^2\phi_B\).
The squared difference is at most \(2\sigma_j\min(1,\phi_A(h)^2/t_j^2)\). Thus each scale \(j<N=\lceil(\log_2 X)/(2d)\rceil\) for \(X\ge16\) contributes at least a dimensional constant times \(X^{1-1/d}a_j^{-1-1/d}\) to the normalized integral with \(\phi_A\) replaced by \(\min(t_j,\phi_A^2/t_j)\). These replacements sum to at most \(4\phi_A\).

If \(\sigma_N/\sigma_0\ge2^{-3dN}\), AM–GM telescopes the penalties and saves all \(N\) scales. Otherwise \(\sigma_N\le2X^{-3/2}|A|\), so \(|\widehat{1_B}|\le|B|\) puts at least half the energy outside \(S_A(t_N)\) and \(V\ge 2^{-N-2}X\). This is stronger. At small \(X\) use the one-scale estimate with \(s=1_A\), giving at least \(\min(X/4,X^{1-1/d}/(8\cdot4^{1/d}))\).

CHECKED constants. Use \(D=d\) in Euclidean space and \(D=1\) on the lattice for the exponents of the volume estimates, \(N\) and the root in \(\epsilon\). For \(j<N\), write \(\sigma_j\le C2^{-Dj}|A|\). Euclidean dilation alone gives \(C=2\). Then \(\|s\|_1^2/\|s\|_2^2\le4a_j\sigma_j\), so \(\epsilon\ge |B|2^j/(4(16Ca_jX)^{1/D})\). Thus the normalized contribution is at least \(X^{1-1/D}a_j^{-1-1/D}/(64(16C)^{1/D})\). Divide by 4 and use \(N\ge\log_2 X/(2D)\). The fast-collapse alternative gives at least \(X^{1-1/(2D)}/8\), which also covers this constant.

For the lattice, order a finite set lexicographically to see its sumset has at least twice its size minus one elements. This yields \(\sigma_j\le1+2^{1-j}|A|\), enough for \(C=3\) since \(2^j\le X\le |A|/2\). For the torus use the CITED connected-group sumset inequality \(|S+S|\ge\min(2|S|,(2\pi)^d)\) for compact \(S\). A doubled lower-level almost-period set cannot cover the torus at tolerance \(|B|/2\). Overlap would then be at least \(|B|/2\) everywhere and strictly larger near zero, contradicting the integrated overlap. This gives the required volume decay with \(D=1\). All Fourier normalizations still use the actual dimension \(d\).

## Limits

CITED earlier Euclidean version in the library’s almost-period-scales entry, [§§2–4](https://hexagonmath.org/2612.07838v1). The paper uses \(C=3\) uniformly. The sharpening uses \(C=2\) only in Euclidean space. The estimate does not identify exact minimizers. I did not check the separate regular-boundary results or best constants.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, useful as a falsifier only. A proposed sharp spatial and Fourier truncation with negligible Hilbert–Schmidt leakage must first beat this free projection example. It is group-blind and of the wrong sign to force a gap.
