---
name: Counting contacts by a two-frequency signature defect
does: Lower-bound distinct contacts of spheres even when one contact can have unbounded local index.
use_when: A global quadratic term competes with signed local terms growing linearly in the same parameter.
kind: counting
field: Low-dimensional topology and dynamics
status: proved
checked: CHECKED here by hand, sawtooth at jumps, coefficient and fixed-prime correction
source: https://arxiv.org/pdf/2612.31629v1 §§2–5 pp. 4–10, Lemmas 3.1–2 and Proposition 3.4
found: 2026-12-22
---

## Statement

PROVED using CITED Gilmer inequality and torus link signatures. Let finitely many oriented $C^1$ embedded spheres in $S^2\times S^2$ have connected union, finite pairwise intersections and no triple points. Write $Z$ for the sum of classes. If a prime $q\ge5$ divides $Z$ in integral homology and some individual class is nonzero modulo $q$, then for any integer $0<s<q/4$ the number $c$ of distinct contacts satisfies
\[
 c\ge(s/q)^2 |Z\cdot Z|.
\]
In the two factor basis $(a,b)^2=2ab$.

## Why it works

Project along a plane regular for both tangent sheets. On a small boundary circle the difference of the sheets winds an integer number of times. Smooth outside the contacts and cone the boundary links. Their oriented types give either an annulus signature (constant) or, up to sign, the $T(2,2m)$ signature $-4mt-\psi(2mt)$ for $m\ge1$, $0<t<1/2$, with $\psi(u)=1-2\{u\}$ off integers and zero at integers.

Write $Q=Z^2$, $x=s/q$, $A_t=2t(1-t)Q+\sum_j\sigma_t(K_j)$. Theorem 2.5 gives $|A_t|\le c$ at both parameters because the mod-$q$ rank is positive. CHECKED $2\sigma_x-\sigma_{2x}$ has absolute value at most one. The remainder $\psi(2u)-2\psi(u)$ is $-1,1$ on the two open half intervals and zero at both jumps. Thus $4x^2|Q|\le 2c+c+c$.

For $C^1$ sphere maps of degree $d$, $|d|\ge2$, take graphs of $f^{n-k}$ and the reversed, swapped graph of $f^k$, $k=q-1<n$, $q\nmid d$. Their contacts count fixed points of $f^n$. Add $r<q$ regular vertical fibres so $d^{n-k}-1+r=0\bmod q$. They cost only $r(1+b_k)$ contacts where $b_k$ is the common preimage count on a regular patch of $f^k$. Let $n$ grow first and then $q$ grow with $s=\lfloor q/4\rfloor$ to obtain liminf of count divided by $|d|^n$ at least $1/8$.

## Limits

Both tests must see precisely the same oriented links. I did not rebuild Gilmer's theorem or verify the full smoothing and link classification. The bounded correction is for fixed prime.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED test paired observables at $x,2x$ on the same seam configuration. A linear term cancels. Kill the proposal if an uncontrolled even quadratic response remains extensive or if errors must be summed over lattice contacts. Open as a diagnostic only.
- Shub growth rate in higher dimensions (2026-12-22) — ARGUED test whether a corresponding local link invariant has bounded second difference. The four-dimensional ambient theorem does not extend automatically.
