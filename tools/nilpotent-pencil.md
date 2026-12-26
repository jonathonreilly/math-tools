---
name: Quadratic inversion by a rank-two nilpotent pencil
does: Convert a space of rank-two generators with nilpotent span into an invertible quadratic perturbation with potentially independent components.
use_when: Coupled quadratic feedback prevents triangular inversion but each parameter acts on a symplectic plane.
kind: counterexample
field: Polynomial automorphisms and nonassociative algebra
status: proved
checked: CHECKED in Lean 4.33.1 the plane identity and the cube of the example pencil. Hand-checked recovery and independence.
source: https://arxiv.org/pdf/2612.39823v1 Lemma 3.3, (3.6)–(3.10), Theorem 4.1 and Corollary 4.2
found: 2026-12-26
---

## Statement

PROVED. Over a field $K$ of characteristic zero take $Y$ finite dimensional, $N_i=\lambda_i\mu_i$ of rank two through $K^2$ ($\mu_i:Y\to K^2$, $\lambda_i:K^2\to Y$), $1\le i\le r$. Require every $N(c)=\sum c_iN_i$ nilpotent. On $P=K^2\oplus K$ use $\omega(u,v)=\det(u,v)$,
$$a_p(u,h)=(hp,\omega(u,p)),\quad q((u,h),(v,k))=hv-ku.$$
On $Y\oplus P^r\oplus P^r$ put
$$F(y,\tau,\tau')=\left(\sum_i\lambda_i q(\tau_i,\tau'_i),\ (a_{\mu_i y}\tau_i)_i,\ (a_{\mu_i y}\tau'_i)_i\right).$$
Then $I-tF$ is a polynomial automorphism over $K[t]$, $JF$ is nilpotent, and the coordinates of $F$ are linearly independent iff $\sum_i N_iY=Y$. An example in dimension 15 uses $Y=K^3$, $N_1(a,b,c)=(b,c,0)$, $N_2(a,b,c)=(0,-a,b)$.

## Why it works

Given output $(z,\sigma,\sigma')$, set $c_i=\omega(\sigma_{i,\mathrm{plane}},\sigma'_{i,\mathrm{plane}})$. Since $a_p^3=0$, invert each auxiliary factor by $1+t a_p+t^2 a_p^2$. The plane identity gives $q(\tau_i,\tau'_i)=q(\sigma_i,\sigma'_i)+tc_i\mu_i y$. Thus
$$y=\sum_{j=0}^{\dim Y-1}t^{2j}N(c)^j\left(z+t\sum_i\lambda_i q(\sigma_i,\sigma'_i)\right).$$
The nilpotence identity extends to indeterminates over an infinite field. Back-substitution solves both ways. The determinant of $I-tJF$ is a polynomial unit equal to 1 at zero, so Cayley–Hamilton applies. With $y=0$ the first outputs span precisely the image sum. Activating one auxiliary copy at a time spans each $P$ by surjectivity of $\mu_i$.

CHECKED. [Lean](../work/2026-12-25/b01/Engel.lean) proves the two components of the cancellation and $N(c)^3=0$ in the example. Log.

## Limits

Nilpotence of the individual generators would not suffice. Simultaneously strictly triangular generators cannot span the target by their images. Simplicity of the polarized algebra in §5 is outside the formal check.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. No direct Wilson use. This example rules out inferring a common flag for a family of linearizations merely from nilpotence of every linear combination.
- Jacobian conjecture (2026-12-26) — ARGUED stress test for common-triangularization approaches. This family admits explicit inverses. It refutes the auxiliary dependence claim, leaving the general conjecture untouched.
