---
name: Completing local evaluations from one residual orbit
does: Force a character evaluation over every residue extension by leaving only one unknown orbit in a norm identity.
use_when: A Brauer obstruction must control degrees of all closed points and the total product over a special fibre is an nth power.
kind: local-to-global
field: Arithmetic geometry
status: proved
checked: CHECKED (Codex) by the resultant, extension scaling and two ramification cases. Purity, duality and global monodromy are not reverified.
source: https://github.com/IulianRobert94/generic-jacobians/blob/c09e12344fdd3a78274404f7c9bfad1147a7ff1f/paper/generic-jacobians.pdf pp. 2–6, Lemmas 3–7, Props. 8 and 10
found: 2026-12-28
---

## Statement

PROVED. Fix $n\ge3$, prime $\ell\equiv1\bmod n$ and a primitive $n$th root $\zeta$ in $\mathbb F_\ell$. Define $\chi_d$ by $y^{(\ell^d-1)/n}=\zeta^{\chi_d(y)}$ on the nonzero elements of $\mathbb F_{\ell^d}$. Let $F(X)=X^n-1-(sX+t)^n$ have degree $n$, simple roots, none with $X(sX+t)=0$, and at most one nonrational Frobenius orbit. Set
$$f(X)=\prod_{a\in(\mathbb Z/n)^\times}\left(\frac{X-\zeta^a}{X-1}\right)^{[a^{-1}]}$$
using integral representatives. If every rational root gives $\chi_1(f)=c$, then every root defined over $\mathbb F_{\ell^d}$ gives $\chi_d(f)=dc\bmod n$.

## Why it works

CHECKED. The product of each fraction over the roots is $F(\zeta^a)/F(1)=((s\zeta^a+t)/(s+t))^n$. With $r$ rational roots the remaining orbit of length $b=n-r$ has norm character $-rc=bc$. Since $\chi_b=\chi_1\circ N$, restriction to degree $d$ multiplies the answer by $d/b$. With no rational root, the total norm forces zero in degree $n$, as required.

PROVED deployment. For $X^n-Y^n-Z^n+\ell W^n=0$, $Z=sX+tY+(\ell/m)W$ with integral lifts and $\ell\nmid m$, use the corestriction from $\mathbb Q(\zeta)$ of $(\ell,(X-\zeta Y)/(X-Y))_n$. For ramification $e$ not divisible by $n$, $e+nv(W)$ strictly exceeds $n\min v(X,Y,Z)$ when $W\ne0$, by the equation and incongruence. Reduction hits the indicated fibre. The tame invariant is $\pm edc/n$. If $n\mid e$, absorbing a uniformizer power in $W$ gives good reduction and invariant zero by CITED purity. The paper arranges cycle type $(1,n-1)$ and primitive $c$ by twisting the product of a sheet stabilizer cover and an étale cyclic cover. A transposition normally generating the stabilizer excludes a common unramified quotient.

## Limits

ARGUED. Two unknown orbits generally give only their combined norm. For the index argument one needs primitive $c$, smooth section and zero invariants elsewhere (the source imposes $\ell\equiv1\bmod n^2\prod_{p\mid n}p$). Then reciprocity forces every point degree divisible by $n$ and a line gives degree $n$. The separate lift to a class killed by $n$ uses a divisor difference whose cyclic norm is principal. The pairing comparison is CITED.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no local-field degree obstruction in the Wilson integral.
- Period–index questions (2026-12-28) — ARGUED try a prescribed reducible fibre with a single unsolved norm. More independent residual orbits than available product identities kills this test.
