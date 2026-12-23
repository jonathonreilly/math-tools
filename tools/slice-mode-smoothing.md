---
name: Unimodal slice smoothing with an additive defect
does: Smooth a coarse Lipschitz map while retaining its original slope plus an explicit defect cost.
use_when: A nearest-point extension has an additive jump and naive smoothing pays dimension on the entire slope.
kind: bound
field: Functional analysis
status: proved
checked: Codex checked the slice integration and score variance by hand
source: https://hexagonmath.org/2612.05133v2 Theorem 2, §4, pp. 4–5
found: 2026-12-22
---

## Statement

PROVED with slope 4 and defect \(2\epsilon\), CHECKED for arbitrary nonnegative \(a,b\). Suppose a bounded Borel map \(H:\ell_q^n\to Y\), \(2\le q\le\infty\), takes values in a finite-dimensional normed space and satisfies \(\|H(x)-H(y)\|\le a\|x-y\|_q+b\). Smooth by \(G(x)=\mathbb EH(x+\sigma Z)\), \(\sigma>0\), the coordinates independent with density \(\cos^2(\pi t/2)\) on \([-1,1]\). Then
\[
 \operatorname{Lip}_q G\le a+\pi b n^{1/2-1/q}/\sigma,\qquad
 \|G-H\|_\infty\le a\sigma n^{1/q}+b .
\]

## Why it works

CHECKED. For each directional slice \(r(t)\) of the scaled product density, log-concavity gives a mode \(t_*\). Subtract the value of \(H\) there in the derivative integral. Integration by parts on both sides gives \(\int|t-t_*||r'|=\int r\), so only \(b\) pays total variation. The one-dimensional log derivative is \(-\pi\tan(\pi t/2)\) with mean zero and variance \(\pi^2\). Independence gives \(\|D_v\rho_\sigma\|_1\le\pi\|v\|_2/\sigma\). The support gives the error bound. For a translated sphere-net map vanishing at one net point, use the nearest net direction times \(\min(1,\|x\|_q)\) and zero at the origin. This gives \(a=4,b=2\epsilon\).

## Limits

The product of radius and derivative losses grows as \(\sqrt n\). I did not check formal code. The source's formalization statement concerns the lower bound.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), untested only on a fixed-dimensional coarse patch. Reject a linkwise application when the dimension grows like the inverse fourth power of spacing with fixed allowed error and fixed defect.
