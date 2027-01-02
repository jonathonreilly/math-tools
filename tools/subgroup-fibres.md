---
name: Subgroup spectral measures and the half-mass test
does: Convert a family of recurrence projections into random subgroups and detect nonfixing fibers by a uniform loss.
use_when: Rigidity groups vary over uncountably many subgroups and an atomic decomposition would miss mass.
kind: rigidity
field: Ergodic theory
status: proved
checked: Codex checked support of the spectral measure, the maximum principle for convolution and the index loss.
source: https://arxiv.org/pdf/2612.36211v1 pp. 8–12, Lemma 3.4 and Lemmas 4.2–4.3
found: 2026-12-28
---

## Statement

PROVED · For a countable abelian group $W$, let $(P_g)_{g\in W}$ be commuting orthogonal projections such that $\{g:P_g f=f\}$ is a subgroup for each vector $f$. There is a projection-valued measure on $\operatorname{Sub}(W)\subseteq\{0,1\}^W$ whose event $g\in S$ has projection $P_g$. A vector $f$ thus gives a finite measure $\sigma$ with $\sigma\{S:g\in S\}=\|P_g f\|^2$.

For any such finite Borel measure, act by simultaneous translations on $\int^\oplus\ell^2(W/S)\,d\sigma(S)$. If a weak operator limit $Q$ of these translations is an orthogonal projection, almost every fiber is zero or averaging on a finite subgroup $U_S$ of $W/S$. For a measurable field of finite subgroups $H_S$ of $W/S$, on each fiber where $Q$ does not fix the uniform probability vector on $H_S$, the mass of $Q\delta_{0+S}$ in $H_S$ is at most $1/2$.

## Why it works

CHECKED · In the joint spectral theorem the forbidden cylinders have projections $I-P_0$ and $P_gP_h(I-P_{g-h})$, all zero. Countability removes them simultaneously. Put $\xi_S=\delta_{0+S}$. Test $Q\xi$ on measurable sets against translated copies of $\xi$, counting distinct cosets once by first occurrence in a fixed enumeration. This gives nonnegative kernels with mass at most one. Commutation with base multipliers and translations gives convolution on a dense span. Idempotence makes each nonzero kernel a probability. At its maximum the convolution average forces all reflected support points to have the maximum value, hence the support is finite and uniform, and closure makes it a subgroup. Failure to fix the uniform vector gives $U_S\not\subseteq H_S$, so the mass is $[U_S:U_S\cap H_S]^{-1}\le1/2$ or zero.

## Limits

Weak limits of translations need not be projections. In the source the projection input comes from lower-degree induction. For integration against subgroup indicators first truncate to $|H_S|\le M$ for square integrability. I did not recheck all polynomial derivative and rank lemmas.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use seen. The compact abelian electric sectors lack the requisite varying infinite-index obstruction and this yields no decay rate.
- ARGUED · Polynomial IP recurrence beyond minimax groups (Question 7.1, 2026-12-28) — the fiber argument survives for the additive rationals. The final strict rank drop fails already for the integers inside the rationals. Open in the source.
