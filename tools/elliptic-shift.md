---
name: Separating transfer traces by shifting one elliptic power
does: Produce bounded gaps between strict inside–outside trace separations for two unimodular products.
use_when: A repeat block can move between two positions while preserving the observations.
kind: construction
field: Spectral theory
status: proved
checked: Codex multiplied the two SU(1,1) products and checked the arc bound
source: https://hexagonmath.org/2612.08393v1 Lemma 3.4, pp. 17–18
found: 2026-12-26
---

## Statement

PROVED. Let $U,P,Q\in\mathrm{SL}_2(\mathbb R)$, $\operatorname{tr}U=2\cos\theta$, $0<\theta<\pi$. For $n\ge1$ compare
$\operatorname{tr}(U^nPU^nQ)$ and $\operatorname{tr}(U^{n+1}PU^{n-1}Q)$.
Their difference is constant. In a common $\mathrm{SU}(1,1)$ basis write $U=\operatorname{diag}(e^{it},e^{-it})$, $t=\pm\theta$, and the first rows of $P,Q$ as $(\alpha_i,\beta_i)$ respectively. Put $R=2|\alpha_1\alpha_2|$ and $\Delta=2\operatorname{Re}(\beta_1\bar\beta_2(e^{2it}-1))$. If $\Delta\ne0$ and $\theta/\pi$ is irrational or has reduced denominator $q>4\pi R/\min(4,|\Delta|)$, exactly one trace has modulus below two and the other above two on a positive-density set of indices with bounded gaps.

## Why it works

CHECKED. The second rows are $(\bar\beta_i,\bar\alpha_i)$. Multiplication gives a shared oscillation $2\operatorname{Re}(\alpha_1\alpha_2 e^{2int})$ with offsets differing by $\Delta$. Write $(|\alpha_i|,|\beta_i|)=(\cosh a_i,\sinh a_i)$. The amplitude exceeds either absolute offset by at least $2\cosh(a_1-a_2)$. Thus both waves traverse the band, and a monotone half-wave has a separating interval of phase length at least $\min(4,|\Delta|)/R$. Use equidistribution and a finite translate cover in the irrational case or the orbit mesh in the rational case.

## Limits

Equal data for the two words need a separate combinatorial argument. Small denominators can miss the interval. I did not replay the source's finite scans or neighborhood certificates.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, failed for real traces of SU(2) holonomies. Their products always have trace in $[-2,2]$, so strict exterior hits are impossible.
