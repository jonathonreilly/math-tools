---
name: A hidden dimension from a commutator and a small ball
does: Recover the dimension, temperature and onsite strengths from a single stationary sum process.
use_when: An unknown quadratic coupling masks a strictly confining diagonal quartic.
kind: rigidity
field: Stochastic inverse problems
status: proved
checked: CHECKED by Codex by extracting the top two surviving degrees directly and computing the sublevel volume. Finite sampling and weak-signal rates not checked.
source: https://hexagonmath.org/2612.07499v1 — Exact identification section, universal quadratic extractor and quartic groups · [TeX 05](../work/05.txt) lines 128, 156
found: 2026-12-27
---

## Statement

PROVED. Let \(dX_i=-((KX)_i+g_iX_i^3+h_i)dt+\sqrt{2T}\,dW_i\) in finite dimension \(N\ge1\), with \(K\) real symmetric, \(g_i,T>0\), \(h_i\) real, independent standard noises, Gibbs initialization and calibrated time. Knowing the process law of \(Y=\sum_i X_i\) on any positive length interval determines \(N,T\) and the multiset of \(g_i\), without distinctness.

## Why it works

Put \(H\) equal to minus the generator, \(M\) multiplication by the sum, \(A=[H,M]\). Successive right derivatives in time gaps give stationary expectations of finite words in \(H,M\). The paper justifies polynomial domains by cutoffs and quartic tails. Under conjugation by the square root of the Gibbs density, \(A=-2T\sum\partial_i\). CHECKED. For \(r=K\mathbf1\) three directional derivatives of \([H,A]\) give multiplication by \(180\sum g_i^2 x_i^2+24\sum g_i r_i\), from the quintic and cubic terms. Thus \(-\mathrm{ad}_A^3[H,A]/1440\) is \(E=c+\sum a_ix_i^2\) with \(a_i=T^3g_i^2\).
Its moments determine its law by the quartic tail. At its lower endpoint \(c\), positive smooth density gives \(\Pr(E-c\le u)\sim C u^{N/2}\) by ellipsoid scaling. Now \(T=[Y]_t/(2Nt)\). Iterating \(G\mapsto-[[H,E],G]/(4T)\) on \(M\) gives multipliers \(\sum a_i^k x_i\). A double bracket with \(H,M\) reads their coefficient sums up to \(-2T\). Use Newton identities.

## Limits

Zero strengths make the ellipsoid degenerate. Identification from an ideal law can be arbitrarily ill-conditioned. The paper uses a joint orbit polynomial for the remaining coefficients.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, untested. Test whether brackets of a plaquette sum with a transfer Hamiltonian generate an independent loop. An exact symmetry fixing the seed and generator but moving that loop rules out such reconstruction. No cutoff-stable density result follows.
