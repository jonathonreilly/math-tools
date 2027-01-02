---
name: Aligning a shrinking puncture before snapshot compression
does: Build a common low-rank trial space for a moving resolution scale and a vanishing far field.
use_when: At a shrinking source the correction stays bounded while it tends to zero at each fixed positive distance.
kind: construction
field: Numerical relativity
status: tested-only
checked: CHECKED the coordinate derivative and pointwise envelope limits. No training replay.
source: https://arxiv.org/pdf/2612.36365v1#page=2 PDF pp. 2–4, §II, POD construction and training method, §III tests
found: 2026-12-28
---

## Statement

**ARGUED, tested only.** For the paper's spinless quasicircular family at separation 10 and total target mass one let $q=M_1/M_2\ge1$, $m=M_2=1/(1+q)$, $r$ distance to the smaller puncture. In each of the two compact coordinates with small puncture at $-1$ use
$$s=(1+\widetilde X)/2,\quad X=2ks/(1-s+ks)-1,\qquad k=\sqrt{2m}.$$
Keep the azimuth. Pull each finite-$q$ correction $u$ to the common grid and divide by $a=m/\sqrt{m^2+r^2}$. Normalize each nonzero snapshot by its Euclidean norm, take left singular vectors of the snapshot-column matrix, and learn coefficients of $u=a\sum_j c_j(q)\phi_j$. For each parameter average the square of the Hamiltonian residual multiplied **before squaring** by squared distance to the axis. Divide this average by its value at the zero correction on the same sample, assumed positive.

## Why it works

**CHECKED.** The derivative $dX/d\widetilde X=k/(1-s+ks)^2$ equals $k$ at the small puncture. The envelope is one there and at most $m/r$ elsewhere. Uniformly bounded reconstructed factors thus enforce decay at fixed $r>0$ as $q$ increases and at least inverse-distance decay at infinity for fixed $q$. The paper retains 47 modes from 129 snapshots.

## Limits

This is a recipe for trial spaces. The map degenerates at infinite ratio and a weighted residual can hide axis errors. Boundedness alone does not imply a particular nonzero central limit. The training and extrapolation comparisons were not independently checked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use as a certificate. Small projected residuals give no uniform trace-norm bound for omitted transfer states.
