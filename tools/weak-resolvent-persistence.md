---
name: Persistence of an eigenvalue through weak limits of resolvents
does: Force nearby singularities for a family with changing domains without norm-resolvent convergence.
use_when: A boundary recedes or a Fourier mode tends to zero, so compactly supported tests survive but global pressure projections change.
kind: decay-and-gaps
field: Spectral perturbation of fluid flows
status: proved
checked: Codex checked the abstract contradiction and the mean-mode approximation
source: https://mathpreprints.org/RMSBK.DPWTN/v1.pdf §§5–6, Propositions 5.1 and 6.1, pp. 8–10
found: 2026-12-26
---

## Statement

PROVED in the paper for Bloch angles and receding walls. CHECKED abstract form. Let \(F_n(z):D_n\to Y_n\) be holomorphic index-zero Fredholm families near a closed disk \(B\) centered at \(z_0\), \(D_n\) Banach continuously embedded in \(X_n\). Suppose the limiting Fredholm problem \(F(z)\) has index zero, is invertible on the boundary and singular at the center. Require the following.

1. For \(z_n\to z\) on the boundary, any \(\|u_n\|_{X_n}=1\) with \(F_n(z_n)u_n\to0\) admits a subsequential limit solving \(F(z)u=0\). If this limit is zero, then \(\|u_n\|_{X_n}\to0\) along that subsequence.
2. For every \(f\) in a dense subset of the limiting target, choose uniformly bounded \(f_n\in Y_n\) such that any \(X_n\)-bounded solutions of \(F_n(z_0)u_n=f_n\) yield a solution of \(F(z_0)u=f\) after extraction.

Both hypotheses apply on every subsequence. Then every sufficiently late \(F_n\) is singular somewhere inside \(B\).

## Why it works

CHECKED. Failure of a uniform boundary inverse estimate supplies precisely the impossible normalized sequence in 1. Boundary injectivity gives surjectivity by the index. If a subsequence has no singularity in the disk, apply the scalar maximum principle to dual pairings of each inverse as \(Y_n\to X_n\). At the center 2 now puts a dense set in the limiting range. Closed range and index zero contradict singularity.

PROVED implementation. Write the operator as a uniformly invertible part plus a localized perturbation. Local strong convergence kills the latter when a weak limit vanishes. Use curls of compact potentials as moving solenoidal tests. For the limiting mean mode, subtract \(R^{-1}\chi(y/R)\int g\) from a compactly supported smooth \(g\) with \(\int\chi=1\) and smooth compactly supported \(\chi\). This makes a zero-integral test with \(H^1\) cost tending to zero.

## Limits

Hypothesis 1 includes a genuine no-escape estimate. Weak convergence to zero alone does not suffice. The conclusion gives neither multiplicity nor convergence of spectral projections. The certified initial eigenvalue and the full uniform shear resolvent estimates were not independently checked.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED Open as a falsification method. If one continuum phase had an isolated small excitation, try to carry it to the finite boxes using localized observables and an independent escape bound. Continuous spectrum and changing infinite-volume Hilbert spaces are immediate obstacles. This direction cannot prove the gap from compactness alone.
