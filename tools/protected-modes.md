---
name: Protected modes and a weighted Gram test
does: Converts a form bound outside a few known modes into a strict generalized spectral bound.
use_when: An indefinite direction obstructs direct coercivity but a nonconstant positive weight can control it.
kind: decay-and-gaps
field: Spectral geometry
status: proved
checked: CHECKED by Codex, operator factorization, off-diagonal term and quantitative margin by hand
source: https://arxiv.org/pdf/2612.33519v1#page=5 (§3.2, Lemma 3.2, with CITED inputs on pp. 3–4)
found: 2026-12-22
---

## Statement

PROVED for two modes. CHECKED finite-rank form. Let $A$ be self-adjoint bounded above, with orthonormal eigenvectors $b_i$, $Ab_i=-\gamma_i b_i$, $1\le i\le k$, and $-A\ge1+d$ on their orthogonal complement in form sense, $d>0$, $\gamma_i<1+d$. For bounded strictly positive $W$ with bounded inverse and $a>0$ set
$$G_{ij}=\sqrt{(1+d-\gamma_i)(1+d-\gamma_j)}\,\langle b_i,(dI+aW)^{-1} b_j\rangle.$$
If $\lambda_{\max}(G)=1-\eta<1$, then
$$\sup_{v\ne0}\frac{\langle v,(A+I)v\rangle}{\langle v,Wv\rangle}\le (1-\eta)a$$
on the form domain. The paper uses $W=r^{-2}$, $\gamma_i=0,1/2$, and two diagonal minors and a determinant.

## Why it works

CHECKED. Set $H=dI+aW$ and $z=H^{1/2}v$. Subtract $aW$ in the numerator. The remainder is at most $\|Bz\|^2-\|z\|^2$, with rows of $B$ given by $\sqrt{1+d-\gamma_i}H^{-1/2}b_i$. Since $BB^*=G$, this is at most $-\eta\langle v,Hv\rangle$. The mixed entry cannot be dropped merely because the original eigenvectors were orthogonal.

## Limits

The tail bound is input. I did not audit the CITED companion estimates or numerical profile enclosures. For $W=I$ this merely tests individual modes.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED conditional test. Compress the half-time transfer operator onto the complement of a unit trial vector. Divide by that vector's positive Rayleigh quotient. If this compression is bounded by $\rho I-H+RR^*$ with $H$ uniformly positive and $R^*H^{-1}R\le I$, the second eigenvalue is at most $\rho$ times the first by the two-dimensional min–max argument. Two modes above that threshold kill the test. ARGUED, open. A shorter-time trace estimate must also control multiplicity. The form bound off the finite collection of modes remains missing for Wilson SU(2).
