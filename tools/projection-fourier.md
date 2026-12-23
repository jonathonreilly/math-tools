---
name: Fourier mass of low-degree idempotents
does: Control all positive Fourier levels of a normalized rank function by its smaller mean mass.
use_when: A Boolean set or rank profile has a low-degree pointwise projection over any field.
kind: bound
field: Boolean analysis and stability conditions
status: proved
checked: Codex checked the mass budget, numerical radius and complementary projection step, without rebuilding the slicing.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000208-polynomial-fourier-growth/polynomial-fourier-growth.pdf (§§4–5, pp. 12–21, Theorems 4.3 and 5.1, Proposition 5.3)
found: 2026-12-22
---

## Statement

**PROVED.** Fix integers \(d\ge2,\ R\ge1\). Over any field let \(P\) be an \(R\times R\) polynomial matrix of degree at most \(d\) in each entry (total degree), with \(P(x)^2=P(x)\) on \(\{0,1\}^n\). Let \(f(x)=\operatorname{rank} P(x)/R\) as a real number. With uniform Walsh coefficients \(\hat f(S)=\mathbb E f(x)(-1)^{\sum_{i\in S}x_i}\),
\[
 \sum_{S\ne\emptyset}(11d^2)^{-|S|}|\hat f(S)|
 \le \min(\mathbb E f,1-\mathbb E f).
\]
For a Boolean scalar polynomial this gives \(\sum_S (11d^2)^{-|S|}|\widehat{(-1)^f}(S)|\le1\).

## Why it works

**PROVED.** Homogenize over \(K[t,u_i]/(u_i^2-tu_i)\). An idempotent becomes a degree-shifting map \(e\) with \(e^2=t^de\). Taking its image in a suitable abelian heart preserves fibre ranks. A stability condition measures size by summing lengths of complex charges of semistable factors. Forgetting the last bit adds the two fibre functions. Subtracting an induced object by a mapping cone preserves their difference since the induced object has identical fibres. This is the saving that pays for the absolute Fourier coefficients of the difference.

**CHECKED.** For the weighted Fourier norm, last-bit splitting gives half the norm of the sum plus \(\rho/2\) times the norm of the difference. Put \(\beta=1/(2d), c=\cos\beta\). In the induction the sum costs at most \(m-(1-c)w\) out of mass \(m\), with \(w\ge0\) the residual charge length in (5.2). The difference costs at most \(\rho c w/\cos(3\beta)\). These fit exactly at \(\rho=(1/c-1)\cos(3\beta)>1/(11d^2)\) since the secant excess is at least \(\beta^2/2\) and \(\cos(3/4)>8/11\). Applying the resulting norm bound of 1 also to \(1-P\) gives the smaller mean. The non-elementary construction of the stability condition in §4 remains unchecked here.

## Limits

An arbitrary low-degree matrix need not be idempotent. A polynomial-time way to find such a representation does not follow. The factor is per Fourier level.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, untested.** A center-sector filter of bounded binary degree would admit a dimension-free noisy expansion. Reject if the sector projection requires increasing degree or the physical averaging retains frequencies above the certified noise radius.
- **Fourier growth of low-degree Boolean polynomials (2026-12-22), ARGUED, open direction.** To improve the radius to order \(1/d\), first confront the one-point counterexample to the intermediate mass inequality in Remark 5.4.
