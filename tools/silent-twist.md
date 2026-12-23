---
name: Preserving a Selmer group through silent primes
does: Keep one twist at rank zero while producing a point on its quadratic partner.
use_when: A local constraint must survive many global changes of the parameter.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: Codex checked the three local cases and substituted the point. Prime production and torsion bounds were not reproduced.
source: https://alpo.ge/papers/hilbert%27s%20tenth.pdf §§2.2–2.4, Lemmas 2.2–2.6 and Proposition 2.7, pp. 4–6
found: 2026-12-22
---

## Statement

**PROVED** Let $F$ be a number field containing a primitive odd prime $\ell$-th root $\zeta$, $K=F(\sqrt q)$ quadratic unramified above $\ell$, $r\in\mathcal O_F\setminus0$. Put $J_d=\operatorname{Jac}(y^2=x^\ell+d)$, $\phi=1-\zeta$ using the action on $x$, and $d=q^\ell r^2$. Let $S$ comprise the primes dividing $\ell!$ or the conductor of $J_d$ which either split in $K$ or lie above $\ell$. Let $\Sigma$ be $S$ together with all inert primes.

For a $\Sigma$-unit $t$ which is an $\ell$-th power locally at $S$, $\operatorname{Sel}_\phi(J_{dt^2})=\operatorname{Sel}_\phi(J_d)$ under the common torsion identification. Start with zero Selmer group (existence of suitable $r$ is CITED from Yu). If $a,b$ are $\Sigma$-units with $a+2rb=1$ and $t=a^{(\ell-1)/2}b$ satisfies those local conditions, then outside finitely many classes modulo $F^{\times\ell}$, $J_{r^2t^2}$ has positive rank unchanged under $K/F$.

## Why it works

**CHECKED** The kernel is the quadratic sign line, unchanged by $t^2$. At $S$ the curves are locally isomorphic by scaling $x,y$. Elsewhere at nonsplit primes the kernel and its Cartier dual have no invariants, so local duality and Euler characteristic give zero first cohomology. Remaining primes have the same unramified condition by good reduction. For the partner take $(a,a^{(\ell-1)/2}(1-rb))$. The identity $(1-rb)^2-r^2b^2=a$ verifies the point. Its nonzero first coordinate precludes fixation by $\zeta$ after embedding by subtraction of infinity. Lemma 2.6 bounds exceptional torsion classes. Quadratic eigenspace splitting now adds zero rank.

## Limits

The local vanishing uses residual characteristic different from the local prime and the roots of unity hypothesis. Producing infinitely many admissible classes is a further arithmetic step (§3, prime triples with congruences). I have not checked it. The final undecidability implication uses Shlapentokh and concerns rings of integers.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use. A twist invisible to one character need not be invisible to the Wilson measure.
- Hilbert’s tenth problem over the rationals (2026-12-22) — ARGUED. The argument supplies no Diophantine definition of the integers in the field. This transfer stops there.
