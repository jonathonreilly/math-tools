---
name: Phase alignment for a multi-affine pair
does: Opens a single contraction into two positive relative weights when a strict zero-free bidisc is available.
use_when: Complex contributions cancel in a tensor contraction and the variables occur at most linearly.
kind: algebraic
field: Lee–Yang theory and randomized computation
status: proved
checked: CHECKED the sign change and second-moment identity algebraically.
source: https://hexagonmath.org/pdf/2612.07074v1 James Sud, §2, equations (9)–(10) and Lemmas 1–2.
found: 2026-12-24
---

## Statement

**PROVED.** If $`G(x,y)=a+bx+cy+dxy`$ is complex and nonvanishing on $`|x|,|y|<R`$ for some $`R>1`$, then $`a+d\ne0`$. Some $`z=e^{i\theta}`$, $`0\le\theta\le\pi`$, makes $`q_\pm=G(\pm z,\pm\bar z)/(2(a+d))`$ both positive and summing to one.

## Why it works

**CHECKED.** Factor $`G(tz,t\bar z)=a(1+ut)(1+vt)`$. Both moduli are at most $`1/R`$, so $`|d|<|a|`$. The ratio of its values at $`1,-1`$ is a product of two right-half-plane Cayley transforms and avoids the negative real axis. Its principal argument changes sign on shifting $`\theta`$ by $`\pi`$. For approximate probabilities $`p_\pm>0`$ summing to one, $`\sum |q|^2/p=1+\sum|q-p|^2/p`$. Conditional errors bounded by $`C\eta^2`$ in that last sum over $`N`$ steps cost at most $`\exp(CN\eta^2)`$ in relative second moment.

## Limits

**ARGUED.** A recursive estimator needs the zero-free property at every prefix and accurate estimates of the ratios. The proof gives no general escape from cancellations. At $`G=1-xy`$ the unit boundary already permits a zero and the contraction vanishes.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Isolate one pair of a plaquette tensor and test the diagonal root radius under all allowed boundary assignments. A root of modulus at most one kills this sufficient condition. Open for a useful SU(2) truncation.
