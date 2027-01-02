---
name: Hilbert drift from one-sided increments
does: Obtain norm convergence after linear rescaling from a projection inequality on every earlier increment.
use_when: Full distances of increments are uncontrolled but their components along the endpoint are small.
kind: rigidity
field: Operator theory
status: proved
checked: CHECKED by hand the common record argument and a quantitative error bound.
source: https://hexagonmath.org/2612.09703v1 Lemma 4 and final remark
found: 2026-12-29
---

## Statement

PROVED. For vectors $h_n$ in a real or complex Hilbert space, $n\ge1$, suppose
$$\operatorname{Re}\langle h_n,h_n-h_k\rangle\le\|h_n\|\|h_{n-k}\| \quad(1\le k<n).$$
Then $h_n/n\to v$ in norm. CHECKED refinement. With $a_n=\|h_n\|$ and $\ell=\inf_n a_n/n$, one has $\|v\|=\ell$ and
$$\|h_k/k-v\|^2\le(a_k/k)^2-\ell^2.$$

## Why it works

Cauchy–Schwarz gives $a_n\le a_k+a_{n-k}$, hence $a_n/n\to\ell$. For $0<c<\ell$ take a strict running record of $a_n-cn$ beyond any prescribed finite set of indices. Such records exist since $a_n-cn\ge n(\ell-c)$. Then $a_n-a_{n-k}\ge ck$ for all those $k$. The same unit vector $h_n/a_n$ pairs to at least $c$ in real part with every $h_k/k$ there. Thus every finite convex combination has norm at least $\ell$. The midpoint and parallelogram law give the Cauchy property, also immediate for $\ell=0$.

CHECKED. The limit is a minimum-norm point of the closed convex hull. Differentiate the squared norm along the segment from $v$ to $h_k/k$ to get $\operatorname{Re}\langle v,h_k/k\rangle\ge\ell^2$, giving the stated error.

## Limits

A rate requires a lower estimate of $\ell$. Scalar subadditivity alone allows $h_n=(-1)^n n$.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. For scale-indexed effective actions this would require every split in one fixed Hilbert metric. Even $h_n=\sqrt n\,u$ for a unit vector satisfies the hypothesis and drifts sublinearly without being bounded. The direct inference to a small unscaled pressure defect fails.
