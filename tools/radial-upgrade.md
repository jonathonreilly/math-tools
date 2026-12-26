---
name: Upgrading radial cap bounds on a retained pair set
does: Gain half a dimension in two pinned directional laws after power-small pair deletion.
use_when: Reverse cap bounds are available but radial projection has no ambient density.
kind: multiscale
field: Geometric measure theory
status: proved
checked: Codex checked the contact interval, Taylor margin and exponent bootstrap, not the slicing theorem.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Falconer-distance-conjecture-in-all-dimensions-September-23-2026/paper.pdf) §4, linear gain, §5, contact interval and thin-tube upgrade [TeX lines 12–312](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Falconer-distance-conjecture-in-all-dimensions-September-23-2026/build/sections/04_preparation.tex#L12-L312)
found: 2026-12-22
---

## Statement

PROVED. Fix integer $k\ge2,\ k-1/2<s<k$. Let $\nu,\rho$ be probabilities on bounded positively separated supports in $\mathbb R^{k+1}$ with ball masses $\le C r^s$. For Borel pair sets $G_N$, take at each pin $x$ the pushforward of $\rho|_{(G_N)_x}$ by $z\mapsto(z-x)/|z-x|$, and interchange roles for the reverse law. Do not normalize. Suppose both laws give every width-$u$ neighborhood of a linear hyperplane mass $\le C u^\zeta$ on the sphere, fixed $\zeta>0$, $2^{-N}\le u\le1$.

Call $q$ available if for every $\epsilon>0$ there are $c>0,C'<\infty$ such that for all large $N$, deleting a Borel subset of product mass $\le C'2^{-cN}$ leaves both directional laws bounded by $2^{\epsilon N}u^q$ on all caps of those radii at every remaining pin (discard null fibers). Availability of $k-1$ implies availability of $k-1/2$.

## Why it works

PROVED mechanism. Regularize just the source into classes with limiting negative log cell mass profile $m$ on normalized depth, Lipschitz, $m(0)=0,\ m(u)\ge su$. The opposite pin law stays unchanged. For $q<k-1/2<t<s$, set $F(u)=\min_{v\ge u}(m(v)-qv)$. It is increasing in the weak sense and Lipschitz. Its total rise exceeds $t-q$. At a differentiability point $A$ with $F'(A)>t-q$ there is contact, and arbitrarily close contact $A<B<\min(1,2A)$. Thus the source has lower growth slopes from the left endpoints $q,t,q$ on $[0,A],[A,B],[B,1]$, respectively.

CHECKED. At scale $R=2^M$ the middle rescaled tolerance is $D=R^{-(B-A)}$. The direction variation is $O(R^{-A})=o(D)$ and the radial Taylor remainder is $O(R^{-2A})=o(R^{-B})$. The linear gain of §4 excludes, except for power-small direction mass, $D^{-q-c_1}$ parallel tubes of width a fixed multiple of $D$ carrying $D^{c_1}$ conditional mass. Heavy projected cells then cost at most $D^{c_1}$ to delete at threshold $D^{q+c_1/2}$. On the outer intervals reverse caps and dyadic distance annuli give the $q$ bounds by Markov. Multiply after pruning low conditional densities. The central gain in the exponent is $c_1(B-A)/2$ before losses.

To raise an available $q$, apply the one-scale improvement to one retained input for every $M\in[\epsilon_1N,N]$ with initial loss below $\epsilon_1$ times the allowed one-scale loss. Sum the geometric deletion tail. Larger radii are trivial for $\epsilon_1$ small. Availability is closed from below since $u\ge2^{-N}$, so improving its supremum unless at the endpoint finishes.

## Limits

The pointwise cap law after deletion need not have positive mass at a specified pin. I did not verify the planar incidence input, endpoint transverse slicing or full regularization argument. Losing the strict margin $B<2A$ breaks the small Taylor error.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen for the cap conclusion. The retained law is unnormalized, which matters before applying any analogue to rare sectors.
- Pinned distances — ARGUED, untested. First check whether deletion leaves positive mass on the pins of interest simultaneously.
