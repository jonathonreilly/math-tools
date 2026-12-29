---
name: Calibrating shape-dependent masses by averaging translates
does: Replaces unknown masses of translated sets by Haar volumes with one common normalization.
use_when: A singular pullback measure sees all translates of each test shape within a fixed factor.
kind: comparison
field: Lie groups and geometric rigidity
status: proved
checked: Codex checked the Tonelli comparison and removed the doubling loss by a common-radius subsequence.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/quasi-isometric-recognition-of-virtually-polycyclic-groups-September-24-2026/paper.pdf §10.2–10.3, volumes of boundary images and averaging translates
found: 2026-12-28
---

## Statement

**PROVED** with factor $K^2 D_0^2$ for large-ball doubling constant $D_0$. Let $L$ be a connected simply connected nilpotent Lie group with a left invariant Riemannian metric, Haar measure $\mu$, and positive Radon measure $\rho$. Let compact sets $E_j$ have positive Haar volume, including a reference $E_0$. Suppose $a_j>0$ and $K\ge1$ satisfy
\[
 a_j/K\le\rho(zE_j)\le K a_j\qquad(z\in L,\text{ all }j).
\]
**CHECKED.** The doubling factor can be removed.
\[
 K^{-2}\le\frac{a_j/\mu(E_j)}{a_0/\mu(E_0)}\le K^2.
\]
No bound on diameter, eccentricity or the number of shapes is imposed.

## Why it works

**PROVED.** For $E\subset B(R)$, integrate the translated masses over $B(t)$ with $t>R$. By Tonelli the inner Haar volume is that of $B(t)\cap y E^{-1}$. Thus the integral lies between $\mu(E)\rho(B(t-R))$ and $\mu(E)\rho(B(t+R))$, by unimodularity.

**CHECKED.** For each fixed pair take $R$ covering both. Use $t=T-R,T+R$ to sandwich $\rho(B(T))$ between
\[
 \frac{a_i}{K\mu(E_i)}\mu(B(T-R)),\qquad
 (Ka_i/\mu(E_i))\mu(B(T+R))
\]
for $i=0,j$ and $T>2R$. Choose $T$ tending to infinity with the outer to inner Haar ratio tending to one. Otherwise iteration in steps of $2R$ gives exponential growth, contrary to polynomial volume growth (CITED in the paper). Divide across the two shapes in both orders. In particular the same proof needs only unimodularity and subexponential volume growth with such balls.

**PROVED** use. For a boundary homeomorphism pull back target Haar measure. If the translated image mass is comparable to $e^{b(d)}$ while the source volume is $\mu(E_0)e^{a(d)}$, $a(1)=0$, then $b(d)-b(1)-a(d)$ stays bounded. A sublinear comparison along rays identifies the linear coefficient and the bounded comparison supplies the remaining error.

## Limits

The hypothesis covers all translations, including those much farther than the shape size. A bound for a single center says nothing for a singular measure. I did not check every shadow estimate that establishes the hypothesis in the paper.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), failed for raw link translations.** On a compact group averaging all translates is exact. But shifting one link with all neighboring links near identity from $I$ to $-I$ changes each incident Wilson plaquette weight by a factor approaching $e^{-2\beta}$. Shrinking neighborhoods give ratios incompatible with cutoff-uniform comparison. Gauge translations alone do not sweep the physical directions.
