---
name: Collision corrections in twisted elliptic reciprocity
does: Replace divergent individual summands by one local coefficient per pole cluster and recover its cusp limit.
use_when: Several shifted periodic factors become singular together in a reciprocity sum.
kind: algebraic
field: Elliptic functions and Dedekind sums
status: proved
checked: CHECKED the period balance, residue scaling and orientation of the jump.
source: https://arxiv.org/pdf/2612.36235v2#page=35 PDF pp. 35–38, §6, twisted elliptic law and corollary at infinity
found: 2026-12-28
---

## Statement

**PROVED, residue form.** Write $e(t)=\exp(2\pi i t)$, $\Im\tau>0$. For $A=am$ with positive integers $a,m$, a Dirichlet character $\psi$ modulo $m$, and $mu\notin\mathbb Z+(\tau/a)\mathbb Z$, set
$$E_{A,u,\psi}(X)=\frac1{2\pi i}\sum_{j\bmod m}\psi(j)e(u(j+X))F_{\tau/a}((j+X)\tau/A,mu),$$
where $F_t(z,v)=\theta'_t(0)\theta_t(z+v)/(\theta_t(z)\theta_t(v))$ uses the odd theta with periods $1,t$ up to multipliers. Take $n\ge1$ such factors and one more with data $(C,\sigma,\chi)$ satisfying the same restrictions. For integer $l$ impose $C\sigma=l+\sum_i A_i u_i$. For complex shifts form
$$L(w)=e(-lw)E_{C,\sigma,\chi}(z+Cw)\prod_i E_{A_i,u_i,\psi_i}(x_i-A_iw).$$
Visit each pole of a factor once modulo $\mathbb Z+\tau^{-1}\mathbb Z$. At $w_0$ where $k$ factors have poles, record
$$[h^{k-1}]\, h^k L(w_0+h).$$
The records sum to zero. For fixed real shifts and parameters with all $mu\notin\mathbb Z$ (including the last factor), as $\Im\tau\to\infty$ each record times $-2\pi i\tau$ tends to the right minus left jump of the product on the real line obtained by replacing each $E$ by $\sum_j\psi(j)e(mu\{(j+X)/m\})/(e(mu)-1)$.

## Why it works

**CHECKED.** The theta multipliers (CITED) give period one for $L$ and total second multiplier $e((C\sigma-\sum A_i u_i-l)/\tau)=1$. Factor poles occur at $X=b+\nu A/\tau$ with $b,\nu$ integral and $\psi(-b)\ne0$. The coefficient is the residue even if a zero cancels a pole. For the limit use $w=w_0+\xi/\tau$. The paper gets a polynomial in $\cot(\pi\xi)$ uniformly on $|\xi|=1/2$ from the theta expansion. Its two vertical limits give the two one-sided values. A positively oriented width-one rectangle integrates the bottom value minus the top, hence the minus sign above.

## Limits

Do not substitute a pole into the orbit series. I checked the contour conversion, not the full theta asymptotics or the other rational cusps.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No pressure application seen. The compact holonomy integrand does not supply this meromorphic period balance.
