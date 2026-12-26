---
name: A three-factor ratio canceling an exceptional prime
does: Remove a repeated valuation and a geometric leading exponent in the same integer-gap argument.
use_when: Adjacent composition factors are powers only after dividing by the same exceptional factor.
kind: algebraic
field: Number theory
status: proved
checked: CHECKED the valuation-one argument, log signs and threshold by hand. Did not verify the separate polynomial certificates.
source: https://arxiv.org/pdf/2612.40041 §6, Theorem 6.1, pp. 9–10
found: 2026-12-26
---

## Statement

PROVED. For integer $P\ge3$ let $U_1=1,U_3=P-1,U_{m+2}=PU_m-U_{m-2}$ on odd indices. If $U_m=y^q$ for positive odd $m$, integers $y>0,q\ge2$, then for prime $p\ge5$,
$$q\ge p(p^2-1)/2\quad\Longrightarrow\quad p^3\nmid m$$
even if $p\mid y$. Also $q\ge12$ excludes $81\mid m$.

## Why it works

CHECKED. Assume $m=p^3k$ (require $3\mid k$ for $p=3$). Write $d=(p-1)/2$, $X_i=(P+2)U_{p^ik}^2$, $B_i=U_{p^{i+1}k}/U_{p^ik}=F_d(X_i)$, $i=0,1,2$. Here $F_0=1,F_1=X-3,F_{j+1}=(X-2)F_j-F_{j-1}$. Thus $X_{i+1}=X_iB_i^2$. Since $F_d(0)=(-1)^dp$, only $p$ can divide two factors of $U_k B_0B_1B_2$. Modulo $p$, $F_d=X^d$ by substituting $X=(z+z^{-1})^2$ and using Frobenius on $(z^p+z^{-p})/(z+z^{-1})$. So either $p$ never divides $X_i$ or always does. In the latter case $d\ge2$ gives $B_i\equiv(-1)^dp\bmod p^2$. For $p=3$, $3\mid X_0$ implies $3\mid U_k$ by $U_{3j}=U_j((P+2)U_j^2-3)$ if $3\mid P+2$, and directly otherwise. Hence $9\mid X_i$ and $B_i=X_i-3$. In all cases $B_i=cw_i^q$ for common $c=1$ or $p$.

Take $\tau=((P+\sqrt{P^2-4})/2)^{-k}<2/5$ and $G_i=\log(1+\tau^{p^i})$. The recurrence gives $\log B_i=-dp^i\log\tau+G_{i+1}-G_i$. The coefficients $(-p,p+1,-1)$ kill **both** constants and the geometric sequence. Thus
$$\log\frac{B_1^{p+1}}{B_2B_0^p}
=pG_0-(2p+1)G_1+(p+2)G_2-G_3\in(0,p\tau).$$
For positivity use $p/(1+\tau)>(2p+1)\tau^{p-1}$ and $G_2>G_3$. For the upper bound use $G_2<G_1$ and $G_0<\tau$. The ratio is $(\mu/\nu)^q$ with $\mu=w_1^{p+1}>\nu=w_2w_0^p$. Its log is at least $q/\mu>q\tau^{dp(p+1)/q}$, impossible for $q\ge dp(p+1)$.

## Limits

The common valuation must be the same modulo $q$ at all three positions. The extra factor of three is used before the ratio is formed.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. The coefficients also cancel a scale-independent correction and a bulk term growing by 16. But a constant positive box defect would then disappear identically. Failed as a stand-alone upper bound on that defect.
