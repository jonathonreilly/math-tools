---
name: Eliminating Lelong mass with a weighted denominator
does: Forces a potential to have zero logarithmic slope despite a vanishing divisor in the integration weight.
use_when: The numerator can vary with a large exponent and its Lelong number can be made small for each fixed exponent.
kind: bound
field: Several complex variables
status: proved
checked: Codex checked the local submean argument and order of limits
source: https://arxiv.org/pdf/2612.37333 Lemma 4.14 and Proposition 4.15 pp. 44–48, especially (4.34)–(4.36)
found: 2026-12-29
---

## Statement

PROVED · local form of the last step. At \(0\in\mathbb C^N\) let \(\phi\) be quasi-plurisubharmonic with finite Lelong number, in the convention \(\nu(\log|z|^2,0)=1\). Let \(g\) be a nonzero holomorphic germ, \(t\) holomorphic vanishing at zero and \(a>\nu(\phi,0)\). Suppose for arbitrarily large fixed \(c>0\) there are quasi-plurisubharmonic \(u_j\) with \(\nu(u_j,0)\to0\) and locally upper bounded functions \(p_j\) such that near zero
\[
\int \frac{|g|^2 e^{(1+c)u_j}}{(e^\phi+|t|^{2a}e^{p_j})^c}\,dV <\infty
\]
for each \(j\), where \(dV\) is Euclidean volume. Then \(\nu(\phi,0)=0\).

## Why it works

PROVED. For \(0<\lambda<\nu(\phi,0)\), the sum in the denominator is at most \(C_j|z|^{2\lambda}\). Hence the numerator times \(|z|^{-2c\lambda}\) is integrable. Add a smooth local correction to \(u_j\) making it plurisubharmonic. Exponentiating the corrected log numerator gives a subharmonic function comparable to the numerator.

CHECKED. Average on \(B(z,|z|/2)\). Volume costs \(|z|^{-2N}\), the weight returns \(|z|^{2c\lambda}\). Taking the logarithmic order yields
\(c\lambda\le N+\operatorname{ord}_0(g)+(1+c)\nu(u_j,0)\).
First let \(j\) grow for this \(c\), then let \(c\) grow. The estimates need no uniform bound on the finite integrals.

## Limits

ARGUED. A single exponent leaves a dimensional loss. A divisorial factor of order proportional to \(c\) could hide the singularity. I did not independently prove the weighted existence estimates in §4 or the model construction in §3.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no direct use. No plurisubharmonic numerator or fixed dimension has been identified for the Wilson density.
