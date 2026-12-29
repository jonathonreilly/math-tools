---
name: A diagonal shift for the fifth trace of a rectangle kernel
does: Lower-bound a signed odd trace by local return moments and a positive quadratic form.
use_when: A crossed product of nonnegative edge weights has negative eigenvalues and row sums fluctuate.
kind: bound
field: Additive combinatorics
status: proved
checked: CHECKED by Codex by expanding the rectangle square, cyclic words and the constant-vector projection.
source: https://doi.org/10.5281/zenodo.25652581 §2.1 Lemmas 1–3, equations (2.2)–(2.3), §2.2 Lemma 5 and §3 Lemma 13
found: 2026-12-26
---

## Statement

**PROVED** (zero-shift specialization of the test with an extra scalar shift in the paper). On finite sets with probability measures $\mu,\nu$, take $W\ge0$ of product mean one. Use $\pi(a,b)=W(a,b)\mu(a)\nu(b)$ on its support and kernel $T_{ab,cd}=W(a,d)W(c,b)$ relative to $\pi$. Set $h=T1$, $D=\operatorname{diag}h$, $S=T+D/3$, $J=T^2-DT/6$. Then $S\succeq0$ and
\[
\operatorname{tr}T^5\ge\operatorname{tr}(J^*SJ)
+\tfrac1{12}\operatorname{tr}(D^2T^3)-\tfrac1{108}\operatorname{tr}(D^3T^2).
\]
Writing $m=E_\pi h>0,V=\operatorname{Var}_\pi h,M=E_\pi h(h-m)^2$, the unit vector $u=(1+\tau(h-m))/\sqrt{1+\tau^2V}$ has for any real $\tau$
\[
\langle u,Tu\rangle\ge
\frac{m+2\tau V+4\tau^2V^2/(3m)-\tau^2M/3}{1+\tau^2V}.
\]

## Why it works

**CHECKED.** Weight a rectangle by the product of its four $W$'s. Let $A,O,R,C$ be integrals of a corner value squared, opposite product, same-row product and same-column product of a real test. The mixed difference square gives $A+O\ge R+C$. Integrating along rows gives $R=E X(a,c)^2$, $O=E X(a,c)X(c,a)$ with $X(a,c)=E_b W(a,b)W(c,b)v(a,b)$. Thus both $R,C\ge |O|$ and $A+3O\ge0$ (the Peng–Wu input, reproved here).

Expand $\operatorname{tr}J^*SJ$. The $DT^4$ terms cancel. The two remaining mixed terms are $\operatorname{tr}(DTDT^2)/36-\operatorname{tr}(D^2T^3)/9$. Bound the first using $2h_i h_j\le h_i^2+h_j^2$ and nonnegative kernels. For the tilted vector project in the $S$ form onto constants, using $S1=4h/3$, then subtract the diagonal.

## Limits

Requires the fourfold product structure. The trace estimate is a lower bound. It does not imply $T\succeq0$. The computer-assisted density and sparse tables were not verified.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. For replica gluing seek an exact crossed kernel after conditioning shared boundary data. Test whether a plaquette crossing the cuts leaves a fifth factor coupling all four corners and whether the desired trace needs the opposite sign. The shift itself also holds in abelian models.
- Sidorenko conjecture (2026-12-26) · ARGUED, open. The fifth trace counts homomorphisms of the ten-vertex Möbius ladder for bipartite weights. Try the test below the density range of the paper, checking highly irregular row sums first.
