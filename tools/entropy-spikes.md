---
name: Entropy production against high density spikes
does: Upgrade an individually finite supremum to a uniform bound by testing a reversible flux on rare high slices.
use_when: Transport gives a convolution bound and a subset has large forward intensity but bounded reverse intensity.
kind: concentration
field: Kinetic theory
status: proved
checked: Codex rederived the entropy test, threshold and absorption conditional on the transport bounds.
source: https://hexagonmath.org/2612.07595v1 §§2.5–2.6 and 3, nearly tangential velocities through uniform control of mass density
found: 2026-12-28
---

## Statement

PROVED — Here is the scalar estimate extracted from the paper, with explicit threshold. Let $n(t)>0$ on $\mathbb R$ be measurable with finite $M=\sup n$. For each $t$ let $a,b\ge0$ be measurable forward and reverse rates with measure $\Gamma_t$ and
$$D(t)=\tfrac14\int(a-b)\log(a/b)\,d\Gamma_t,\quad \int_{\mathbb R}D(t)/n(t)\,dt\le H.$$
Use zero at a double zero and infinity for one zero. For $n(t)\ge n_0\ge1$ suppose a common event for the two rates at that slice has $\int_S a\ge c n(t)$ and $\int_S b\le B$, $c>0$. Suppose also
$$M\le C+\theta M+L\sup_y\int e^{-\alpha|t-y|}n(t)\,dt$$
with fixed $C,H,B,L\ge0$, $0\le\theta<1$, $\alpha>0$. For $N\ge n_0$ with $c\log N-B>0$ and $4LH/(c\log N-B)\le(1-\theta)/2$,
$$M\le 2(C+2LN/\alpha)/(1-\theta).$$

## Why it works

CHECKED — Discard the nonnegative entropy integrand off $S$. The forward relative entropy $a\log(a/b)-a+b$ dominates $\lambda a-(e^\lambda-1)b$ by minimization and is bounded by the symmetrized integrand. Set $\lambda=\log n$. Thus the length of $\{n>N\}$ is at most $4H/(c\log N-B)$. On this set bound the convolution by length times $M$, elsewhere by $2N/\alpha$, and absorb.

PROVED — For hard spheres pair the abundant slow particles with a fixed positive mass of fast axial ones. Restrict exit directions so both outgoing axial speeds stay away from zero. Reversibility and the axial pressure bound then cap the reverse mass. Grazing bands of angular size $\lambda$ have flight length of order $\lambda$, cancelling the dangerous transport denominator.

## Limits

The initial finiteness of $M$ matters. The global entropy budget must be uniform in the approximations. The paper's constants may depend on Mach number. I did not reconstruct the two-collision regularity or the velocity-grid limit.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open diagnostic for high local density along an interpolation. Look for a positive disintegration with two rates and a bounded total relative entropy per physical block. Kill if integrating production costs one constant per cutoff step or if reversal carries the same large density. A direct use on a stationary detailed-balance kernel fails since the forward and reverse laws agree.
