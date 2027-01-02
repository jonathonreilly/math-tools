---
name: Logarithmic descent with changing square offsets
does: Subtract two limiting logarithmic sizes from a unique largest size while retaining three square equations.
use_when: One entry dominates the other two and descent breaks equality of the offsets.
kind: algebraic
field: Diophantine equations
status: proved
checked: Conjugate product and transformed squares by Codex (hand check)
source: https://hexagonmath.org/2612.09508v1 §14, subtraction of logarithmic proportions
found: 2026-12-29
---

## Statement

PROVED. Along a sequence of positive integer triples with $r^2=AB+u$, $s^2=AC+v$, $t^2=BC+w$ for fixed nonzero integer offsets and nonnegative integer roots, suppose the logarithms divided by a common scale tending to infinity converge to positive $\alpha,\beta,\gamma$ with $\gamma>\max(\alpha,\beta)$. Then $\gamma\ge\alpha+\beta$. There is an eventually positive integer replacement $C'$ with limiting log size $\gamma-\alpha-\beta$ for which the offsets become $u,uv,uw$ respectively.

## Why it works

CHECKED. Form $E_\pm=2ABC+wA+vB+uC\pm2rst$. Direct expansion gives
$$E_-E_+=(wA+vB+uC)^2-4(ABvw+ACuw+BCuv+uvw).$$
The product is asymptotic to $u^2C^2$ since $A+B=o(C)$. The plus term is asymptotic to $4ABC$. Hence $C'=E_-\sim u^2 C/(4AB)$, and positivity and integrality force the inequality. Expand $(rs-At)^2=AC'+uv$ and $(rt-Bs)^2=BC'+uw$.

## Limits

Use the original log scale. At a tie or zero limiting component the argument can stop. Only finitely many prescribed steps keep the offsets fixed along the sequence. The identities for the product and both squares are also kernel-checked in Affinity.lean. I did not check the separate terminal and persistent cases.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No use seen. There is no integer descent of the pressure with preserved square equations.
