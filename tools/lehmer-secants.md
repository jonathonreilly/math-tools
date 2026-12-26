---
name: Canceling exponential growth with two divisor secants
does: Exclude pairs of divisors of a perfect-power index using an exponentially small positive log difference.
use_when: Two coprime-to-index composition quotients must be powers and their leading exponents are commensurable.
kind: bound
field: Diophantine equations
status: proved
checked: CHECKED the hyperbolic normalization, coprimality, strict sign and final integer gap by hand. No bounded-index searches replayed.
source: https://arxiv.org/pdf/2612.40041 §5, Theorem 5.1, p. 8
found: 2026-12-26
---

## Statement

PROVED. For integer $P\ge3$, define $U_1=1,U_3=P-1,U_{m+2}=PU_m-U_{m-2}$ at positive odd indices. If $U_m=y^q$ with integers $y>0,q\ge2$, and $3\le a<b$ divide $m$ with $\gcd(y,ab)=1$, then
$$q<\mathrm{lcm}((a-1)/2,(b-1)/2).$$

## Why it works

CHECKED. Put $\lambda=(P+\sqrt{P^2-4})/2$, $k=m/\mathrm{lcm}(a,b)$, $u=k\log(\sqrt\lambda)$, $\tau=e^{-2u}$. From the recurrence $U_j=\cosh(j\log\sqrt\lambda)/\cosh(\log\sqrt\lambda)$. Thus $U_{tj}/U_j$ is $F_{(t-1)/2}((P+2)U_j^2)$ for odd $t$, where $F_0=1,F_1=X-3,F_{i+1}=(X-2)F_i-F_{i-1}$. The constant term is $(-1)^i(2i+1)$. For $j=k,ak,bk$ this makes $U_j$ coprime to $U_m/U_j$, so each is a $q$th power.

Write $A_t=\cosh(tu)/\cosh u$, $A_a=w^q,A_b=v^q$, and reduce $d:e=(a-1):(b-1)$ to $\delta:\eta$, taking $d=(a-1)/2,e=(b-1)/2$. Strict convexity of $\log\cosh(tu)$ gives
$$0<\delta\log A_b-\eta\log A_a<(\eta-\delta)\tau.$$
Indeed $A_t=\tau^{-(t-1)/2}(1+\tau^t)/(1+\tau)$, so the leading terms cancel. Since $v^\delta\ge w^\eta+1$ and $w^q<\tau^{-d}$, the difference is at least $q/(w^\eta+1)$ and less than $(\eta-\delta)w^{-q/d}$. If $q\ge d\eta$, this implies $d\eta<(\eta-1)(1+2^{-\eta})<\eta$, impossible.

## Limits

The divisors can overlap. Coprimality with the base of the power is essential to this extraction. For a recurring common exceptional prime use the three-factor argument instead.

## Tried on

- Yang–Mills (2026-12-26). No use seen. A strict integer gap after taking a root has no analogue for continuous Haar partition functions.
- Perfect powers in Lucas sequences (2026-12-26). ARGUED. Test other families for a fixed sign of the subleading term first. Oscillating signs can defeat the secant bound.
