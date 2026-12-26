---
name: A norm and invariant-line test for scattered graphs
does: Decide whether a semilinear graph over a quadratic extension meets each ambient line in at most one base-field dimension.
use_when: A determinant splits into a norm obstruction and a linearized equation with a trace constraint.
kind: algebraic
field: Finite geometry
status: proved
checked: CHECKED by Codex by expanding in the quadratic basis and recomputing the trace condition
source: https://arxiv.org/pdf/2612.41396 · §3 Theorem 1.1 and §2 Lemma 2.2, pp. 4–5
found: 2026-12-26
---

## Statement

**PROVED.** Let $q$ be a prime power, $t\ge3$, $K=\mathbb F_{q^t}$, $L=\mathbb F_{q^{2t}}$, $\theta$ a generator of $\operatorname{Gal}(K/\mathbb F_q)$, $u\in L\setminus K$, and $Pz=Mz^\theta$ with $M\in GL_2(K)$. The $\mathbb F_q$-space $\{uz+Pz:z\in K^2\}$ has dimension $2t$ and intersects each $L$-line in dimension at most one over $\mathbb F_q$ iff $\chi_{P^t}$ is irreducible over $\mathbb F_q$ and $\det(P^t)\ne N_{L/\mathbb F_q}(u)$.

## Why it works

**CHECKED.** Write $[z,w]$ for the two-column determinant, $v=[z,w]$, $a=N_{L/K}(u)$, $b=\operatorname{Tr}_{L/K}(u)$. The determinant of the images has constant and $u$ coefficients
$$\det(M)v^\theta-av,\qquad bv+[Pz,w]+[z,Pw].$$
For independent inputs over $\mathbb F_q$ with $v=0$ both vanish exactly on an invariant $K$-line, equivalent to reducibility by Lemma 2.2. For $v\ne0$ the first vanishes precisely for solutions of $v^\theta/v=a/\det M$, possible iff the norms agree.

For the converse with no invariant line use the basis $e,Pe$, so $P(x,y)=(A y^\theta,x^\theta+B y^\theta)$. Solve $-Av^\theta=av$ and put $z=(1/x,0)$, $w=(\lambda/x,vx)$. The second condition becomes
$$\lambda^\theta-\lambda=-bvxx^\theta-Bv^\theta(x^\theta)^2.$$
Its right side has trace a quadratic form in $t$ base coordinates. **CITED** Chevalley–Warning gives a nonzero zero. Trace zero then gives $\lambda$.

## Limits

The reverse direction uses $t>2$. At $q=2$ both norms are one, so this construction fails. I did not check all equivalence and minimum-support claims.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. These line intersections do not control the sizes of continuous group integrals.
