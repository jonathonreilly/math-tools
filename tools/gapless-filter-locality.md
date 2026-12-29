---
name: Locality of filtered evolution without a spectral gap
does: Obtain an almost exponential commutator bound before testing whether the filter transports a spectral band.
use_when: A parameter-dependent finite-range system has unknown low energies but uniform local generator estimates.
kind: decay-and-gaps
field: Quantum lattice dynamics
status: proved
checked: CHECKED by Codex for the Fourier sign, near-time split and a two-level failure of transport. Lieb–Robinson iteration is CITED.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/automorphic-equivalence-gapped-phases.html §§2–5, AY 3.5, AY 1.4 and AY 1.1
found: 2026-12-28
---

## Statement

**PROVED** AY 3.5. Take finite \(\Lambda\subset\mathbb Z^\nu,\nu\ge1\) in the \(\ell^1\) distance, matrix sites of constant dimension \(N\ge2\), and \(H(s)=\sum_{X\subseteq\Lambda}\Phi_X(s)\), terms extended by identity. Each self-adjoint interaction is norm \(C^1\) on \([0,1]\), zero beyond diameter \(R\), with \(\|\Phi_X\|,\|\Phi'_X\|\le M\) for fixed \(M>0\). Fix \(\gamma>0\). Use a real even integrable \(w\) of integral one with transform zero on \(|\omega|\ge\gamma\) and
\[
 |w(t)|\le K e^{-\eta\theta(|t|)},\qquad
 \theta(r)=r/\log^2(e+r),\quad K,\eta>0.
\]
Such weights exist by the paper. Put \(W(t)=-\operatorname{sgn}(t)\int_{|t|}^\infty w(u)\,du\) off zero and
\[
D(s)=\int W(t)e^{itH(s)}H'(s)e^{-itH(s)}\,dt,\qquad
U'=-iDU,\quad U(0)=I.
\]
There are \(C,c>0\) independent of the volume and path within this class such that for all \(s\in[0,1]\), disjoint supports \(X,Y\) and operators \(A,B\) there,
\[
\|[U(s)^*AU(s),B]\|\le C\|A\|\|B\|\sum_{x\in X,y\in Y}e^{-c\theta(\|x-y\|_1)} .
\]
No spectral hypothesis is used.

## Why it works

**CHECKED**. This \(W\) is the negative of the paper's signed tail and absorbs the minus sign of its flow convention. Its distributional derivative is \(w-\delta_0\), so \(\int W e^{i\omega t}dt=-i/\omega\) outside the window. For a local derivative term and exterior unitary, split at \(|t|=m/(2v)\). A velocity estimate \(C_0 e^{v|t|-m}\) costs at most \(C_0 e^{-m/2}\|W\|_1\) inside. Outside pay twice the derivative norm times the \(L^1\) tail. Average over exterior unitaries and difference successive balls to localize the generator.

**CITED** AY 1.1. Summing balls containing both sites and applying a second Lieb–Robinson bound to the parameter flow retains the profile with smaller rate.

## Limits

The constants can deteriorate as \(\gamma\) shrinks. A two-level example \(H(s)=s\,\mathrm{diag}(0,1)\) has \(D=0\) by oddness, but the ground projector changes rank at zero. Locality cannot transport it. See [separated-band transport](filter-band-transport.md).

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** A test for comparing observables after a fixed physical blocking. First show that the blocked time generator has the stated interaction bounds. Finite-dimensional truncation alone gives no uniform control. Test \(\gamma\) in physical units and reject if the velocity divided by \(\gamma\) diverges in physical length or the norm bound grows with the cutoff. Open.
