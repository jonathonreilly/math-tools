---
name: Rational-angle exclusion by a small conjugate norm
does: Force a nonreal recurrence root of rational argument onto the unit circle.
use_when: A root can be expressed in terms of its phase ratio and conjugates have squared modulus below two.
kind: rigidity
field: Algebraic number theory
status: proved
checked: Codex checked the conjugation identity, integer norm and trinomial application.
source: https://arxiv.org/pdf/2612.36182v1 pp. 5–8, Lemmas 6 and 11–12
found: 2026-12-28
---

## Statement

PROVED · For integer $q\ge3$, any nonreal root $z$ of $z^q-z^{q-1}+1=0$ with $\arg(z)/\pi$ rational is a primitive sixth root of unity. CHECKED reusable form. Let $z\ne0$ be an algebraic integer, $u=\bar z/z$ a root of unity, and $z\in\mathbb Q(u)$. If every conjugate of $z$ has modulus strictly below $\sqrt2$, then $|z|=1$.

## Why it works

CHECKED · In the cyclotomic field conjugation commutes with every embedding. Thus $uz^2-1$ is integral with all conjugates of the form $|\sigma z|^2-1\in(-1,1)$. Its integer norm must be zero. In the trinomial case subtract the equations for $z,uz$ to get $z=(u^{q-1}-1)/(u^q-1)$. A zero denominator would also force $u^{q-1}=1$, impossible for $u\ne1$. CITED · The Mahler measure is at most the coefficient Euclidean norm $\sqrt3$. Nonreal roots outside the unit circle occur in conjugate pairs, so their squared moduli are at most $\sqrt3$. Every conjugate here is nonreal, since its conjugation ratio is a conjugate of $u\ne1$. Now $|1-z|=|z|^{1-q}=1$ fixes the two possibilities. Substitution allows them precisely for $q\equiv2\bmod6$.

## Limits

Do not commute conjugation and embeddings in an arbitrary number field. Rational-angle exclusion alone gives no quantitative separation. The source next invokes a lower bound for linear forms in logarithms to control the leading cosine. I did not verify the boundary behavior of the infinite zeta product.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use. A positive transfer spectrum has real eigenvalues and no dominant oscillatory conjugate pair to separate.
