---
name: Full trace comparison in moving positive frames
does: Multiply the contraction factors of positive rectangular matrices to bound the doubled trace, even after cyclic changes of basis.
use_when: Singular directions of a long product matter with multiplicity and there are favorable bases at intermediate cuts.
kind: decay-and-gaps
field: Higher Teichmüller theory and transfer operators
status: conditional
checked: Codex proved the trace argument by hand and kernel-checked the rational two-factor inequality, trace summation and threshold arithmetic in Lean 4.37.1
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/fock-goncharov-positive-local-systems.html §3, QO 3.40, folded Lean proof annotation, and §§4, 7 for inspiration. Trace result derived here
found: 2026-12-28
---

## Statement

PROVED (source). For a closed oriented surface of genus at least two, a Hitchin representation in $\mathrm{PGL}_m(\mathbb R)$, $m\ge2$, and a finite generating set, consecutive log singular-value ratios of any lift of $\rho(\gamma)$ are bounded below by $c|\gamma|-C$ for some $c>0,C\ge0$. The proof annotation uses frames giving long strings of totally positive matrices and bounded end factors. The chain contraction is CITED there.

CHECKED (separate trace lemma). Take compatible strictly positive finite real matrices $A_1,\ldots,A_m$ with $M=A_1\cdots A_m$ square. Put
$$C(A)=\max_{i,j,k,l}\frac{A_{ik}A_{jl}}{A_{il}A_{jk}},\quad q(A)=\frac{\sqrt{C(A)}-1}{\sqrt{C(A)}+1},\quad p=\prod_i q(A_i).$$
Then
$$\frac{\operatorname{Tr} M^2}{(\operatorname{Tr} M)^2}\ \ge\ \left(\frac{1-p}{1+p}\right)^2.$$
Any cyclic changes $A_i=S_i^{-1}B_i S_{i+1}$ with $S_{m+1}=S_1$ are allowed if the resulting entries are positive. No bound on the condition numbers enters the exact trace inequality. It also holds for continuous strictly positive kernels between compact spaces with full-support probability measures, using cyclic kernel integrals and suprema.

## Why it works

CHECKED. For two factors $A,B$, the cross ratio of $AB$ is $E(uv)/(Eu\,Ev)$ with weights proportional to $A_{jt}B_{tl}$, $u=A_{it}/A_{jt}$, $v=B_{tk}/B_{tl}$. Rescale so $1\le u\le U=C(A)$ and $1\le v\le V=C(B)$. Put $x=Eu,y=Ev$. Then
$$E(uv)\le\min\{V(x-1)+y,\ U(y-1)+x\}.$$
After dividing by $xy$, the first bound decreases and the second increases with $y$ for fixed $x$. Their intersection has $x=1+(U-1)t,\ y=1+(V-1)t$. The bound there is $1+(U-1)(V-1)t(1-t)/(xy)$. With $z=t/(1-t)$, the denominator $xy/[t(1-t)]=1/z+U+V+UVz$ is at least $(\sqrt U+\sqrt V)^2$. Endpoints and constant factors give ratio one. Thus $q(AB)\le q(A)q(B)$. Iterate, then sum $M_{ij}M_{ji}\ge M_{ii}M_{jj}/C(M)$ over both indices.

For a direct rational certificate put $U=a^2,V=b^2,w=E(uv)$ with $a,b>1$. On the branch $(U-1)(y-1)\ge(V-1)(x-1)$ the difference $(U-1)((ab+1)^2xy-(a+b)^2w)$ is a sum of three nonnegative terms. The square term is $(V-1)((U-1)-(ab+1)(x-1))^2$. The other two are the branch slack times $(ab+1)^2x-(a+b)^2$ and the moment slack $V(x-1)+y-w$ times $(U-1)(a+b)^2$. Exchange the letters for the other branch. These bounds and the finite trace summation were checked over the rationals. The real argument above is by hand.

The same contraction on matrices of minors explains the paper's use of total positivity. The trace argument here only needs entrywise positivity. It incurs no factor for the number of excited states.

## Limits

A noncyclic end change can destroy the trace comparison. Separate good bases for separate blocks may be incompatible. A mere bound on the second eigenvalue is insufficient. See [the short-trace obstruction](short-trace-veto.md). This pays for the worst four entries in each chosen frame.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. Open for the SU(2) Wilson theory. For each axis doubling, factor the full-period transfer at the same coupling in cyclic frames. A sufficient target is $p\le 1/6001$ in each rectangle, since the log loss is at most $2\log((1+p)/(1-p))\le4p/(1-p)$ and the weights sum to 15. First apply the short-trace veto to any proposed collection of good cuts. CHECKED. [Disjoint frustrated plaquettes](frustrated-cuts.md) exclude the usual one-layer factors even with endpoint weights. Genuinely mixing frames remain open. The comparison alone would apply to U(1).
