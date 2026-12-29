---
name: Exact prime-square cancellation on a cusp with a singular row
does: Gives the modulus of every Fourier coefficient with unit vertical frequency on a completed cusp.
use_when: A sieve region has one short row period and generic points on a parametrized cubic.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex — summed the lifts in both horizontal cases
source: https://github.com/AndrewVSutherland/ecq-conductor-count/blob/586ef9390a4645915ca6794c80fd1071c0ca0c30/PROOF.md §3 (PrimeSquare and Count/Rectangles)
found: 2026-12-28
---

## Statement

PROVED. Let $p\ge5$ be prime. Modulo $p^2$ take
$$E=\{(-3t^2,2t^3):p\nmid t\}\cup\{(pa,0):a\bmod p\}.$$
For integers $h,k$ with $p\nmid k$,
$$\left|\sum_{(x,y)\in E} e^{2\pi i(hx+ky)/p^2}\right|=p.$$

## Why it works

CHECKED. Recover $t=-3y/(2x)$ on the first part. Sum first over $t=t_0+pj$. The lift sum is zero unless $6t_0(kt_0-h)=0\bmod p$. If $h$ is a unit there is one admissible stationary class giving $p$ times a phase, and the singular row cancels. If $p\mid h$, only the singular row survives and contributes $p$.

## Limits

No such saving at $(0,0)$, where the answer is $p^2$. In the sieve, fit horizontal strips to whole row periods and evaluate the zero vertical line separately. The composite-modulus bookkeeping and conductor identification were not replayed.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — No direct use. Linearizing an oscillatory lift needs exact character orthogonality and this particular split of stationary points. A positive Wilson weight supplies neither hypothesis by itself.
