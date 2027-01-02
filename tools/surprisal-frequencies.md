---
name: Fourier obstructions to approximate tensor factorization
does: Read lattice and variance obstructions from a dimension-free perturbation estimate for complex power sums.
use_when: A sorted probability spectrum should approximately contain many copies of a prescribed factor with arbitrary residual spectrum.
kind: rigidity
field: Quantum information
status: proved
checked: Assistant checked continuity at zero, both frequency regimes and a multiplicity countertest
source: https://arxiv.org/pdf/2612.36987 Supplement Lemma S2 and Proposition S1 pp. 10–11
found: 2026-12-29
---

## Statement

PROVED. For finite probability lists \(a,b\), sort decreasingly and pad by zeros. Use natural logarithms. Define
\[
 \chi_a(t)=\sum_{a_i>0} a_i^{1-it},\quad G(a)=\overline{\langle\log(a_i/a_j):a_ia_j>0\rangle_{\mathbb Z}},
 \quad V(a)=\mathrm{Var}_{i\sim a}(-\log a_i).
\]
Then \(|\chi_a(t)-\chi_b(t)|\le\sqrt{1+t^2}\|a^\downarrow-b^\downarrow\|_1\). For fixed \(p,q\), if the sorted distance of \(p^{\otimes n}\) from \(q^{\otimes m_n}\otimes r_n\) tends to zero for arbitrary finite residual laws \(r_n\) and \(m_n/n\to c>0\), then \(G(q)\subseteq G(p)\) and \(cV(q)\le V(p)\). Group inclusion already follows with one target copy.

## Why it works

CHECKED. Integrate the complex derivative on the positive axis, whose modulus is constant, and pass to zero by continuity. Products multiply \(\chi\), residual moduli are at most one, and modulus one means all phases coincide. Test at \(2\pi/h\) if \(G(p)=h\mathbb Z\), at all frequencies for the zero group. For the variance test take \(t=z/\sqrt n\) and compare limits \(e^{-z^2 V(p)/2}\le e^{-cz^2 V(q)/2}\). This avoids any dimension-dependent continuity of variance itself.

## Limits

CITED. The operational reduction to approximate factorization uses the one-shot conversion result in Lemma S1. I did not verify the full achievability argument. CHECKED. Uniform laws of every rank have \(|\chi|=1\) identically despite distinct purities.

## Tried on

- Yang–Mills (2026-12-29) — CHECKED, failed alone. For normalized transfer powers the modulus is blind to equal-weight multiplicity. See the Cauchy average and missing rank term in coverage. CHECKED. [Successive phase overlaps](phase-overlap.md) use different powers to detect changes in the dominant eigenspace. ARGUED, open for Wilson estimates.
