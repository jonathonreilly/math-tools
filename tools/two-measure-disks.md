---
name: Gaussian disk selection retaining a dominated measure
does: Peel mass into weakly correlated filters while retaining fixed energy for a second measure.
use_when: The measure controlling cross terms dominates the one whose mass must survive, but the two may concentrate differently.
kind: concentration
field: Fourier analysis
status: proved
checked: CHECKED by Codex by comparing the second-measure drop to the squared filters inside and outside enlarged disks.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/cylinders.pdf §5, pp. 7–8, especially (6)
found: 2026-12-28
---

## Statement

PROVED in the disk selection. On finitely many planar points take weights $0\le\nu_m\le\mu_m$, $\sum\mu_m\le1,\sum\nu_m\ge d>0$. For $0<q<d/4$ suppose every point carries $\mu$-mass less than $q$ (combine coincident sites). There are at most $e^2/q$ filters
\[
 g_i(x)=e^{-|x-z_i|^2/r_i^2},\qquad a_i=g_i\prod_{j<i}(1-g_j)
\]
with $\sum_i a_i\le1$, $\sum_{i,j}(\sum_m\mu_m a_i(x_m)a_j(x_m))^2\le Cq$ and $\sum_{m,i}\nu_m a_i(x_m)^2\ge c(d)>0$.

## Why it works

Start $b=1$. While $\sum\mu b^2\ge d/2$ take a smallest disk holding $q$ or more residual mass $\mu b^2$, form its Gaussian and update $b\gets b(1-g_i)$. The drop is at least $e^{-2}q$. Cover each radius $(n+1)r_i$ disk by $O((n+1)^2)$ half-radius disks, each carrying less than $q$. Hence the Gaussian-weighted residual beyond $Ur_i$ is at most $Cq\sum_{n\ge U}(n+1)^2e^{-n^2}$ for integer $U\ge0$. At zero this bounds every Gram entry, while the entry sum is at most one.
 
CHECKED the total $\nu b^2$ drop is at least $d/2$. Sum twice the tail estimate over at most $e^2/q$ stages and choose $U=U(d)$ making it at most $d/4$. Inside, $g^2/(2g-g^2)\ge e^{-U^2}/2$, giving $c(d)=de^{-U^2}/8$.

## Limits

No radius lower bound follows from small atoms alone. The cylinder argument also has vanishing mass in each fixed disk, forcing radii to infinity for affine approximation on a wider shell. I did not verify every Floquet transfer.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED test whether a normalized spectral weight dominates the desired insertion with a cutoff-independent fraction. Compression by a bounded observable gives upper domination, but a vanishing fraction of the total trace is fatal. No bound on absolute trace size.
- Thick-set observation in the plane (2026-12-28) — PROVED a useful selection when the secondary weight is the local vertical average. A general mask still needs overlap control.
