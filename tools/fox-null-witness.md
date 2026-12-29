---
name: "Two-prime Fox derivative obstruction"
does: "Detect a nonzero second cohomology class by a single row vanishing on evaluated word derivatives."
use_when: "One prime controls module characteristic while a different prime must absorb the relator order."
kind: algebraic
field: "Group cohomology"
status: proved
checked: "CHECKED by Codex. Verified the averaging projection and nonvanishing functional modulo coboundaries."
source: "https://hexagonmath.org/2612.07426v1 §4, witness-to-nonprojectivity proposition and §7 witness construction"
found: 2026-12-28
---

## Statement

**PROVED** using **CITED** Lyndon resolution. Let \(F\) be free of finite rank with basis \(B\), \(u\ne1\) not a proper power, \(p\ne\ell\) primes, and \(\rho:F\to GL_n(\mathbb F_q)\) in characteristic \(p\) with \(\rho(u)^{\ell^j}=I\). Given a nonzero row \(v\) killing \(\rho(\partial_g u)\) for all \(g\in B\), let \(N=\ell^{\max(1,j)}\), \(\Gamma=F/\langle\!\langle u^N\rangle\!\rangle\), \(M=\mathbb F_q^n\) the column module. Then \(H^2(\Gamma,M)\ne0\). Here \(\partial_g h=1_{g=h}\) on generators and \(\partial_g(ab)=\partial_g a+a\partial_g b\) on words, extended linearly.

## Why it works

**CHECKED.** The Fox identity \(u-1=\sum_g(\partial_g u)(g-1)\) gives \(v\rho(u)=v\). With \(C=\langle\bar u\rangle\) the resolution gives \(M^C/\sum_g\rho(\partial_g u^N)M\) because \(C\) has order \(N\) prime to the characteristic. The row kills the denominator by the power rule. But \(E=N^{-1}\sum_{i<N}\rho(u)^i\) projects onto \(M^C\) and \(vE=v\), so \(Em\) survives whenever \(vm\ne0\).

## Limits

A fixed row alone does not control the order of the entire matrix. **PROVED** in the paper by prescribing generator actions just on the word's prefix vectors, varying the unused directions, and choosing distinct roots of \(\ell\)-power order in the dominant polynomial family. I checked neither the periodic module theorem nor all incidence counts. **CITED** goodness and a cohomological-dimension criterion are needed for the profinite application.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. This detects an exact quotient obstruction, without any quantitative estimate of real Wilson weights.
