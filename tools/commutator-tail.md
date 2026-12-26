---
name: A uniform small-ball bound for the commutator of two Wilson loops
does: Bound the probability that two conditioned SU(2) holonomies nearly commute by summing only odd-dimensional spins.
use_when: A logarithmic singularity is concentrated on commuting pairs and each word contains a line of fresh links.
kind: concentration
field: Compact group harmonic analysis and lattice gauge theory
status: conditional
checked: CHECKED by hand from the stated conditional laws, including the Haar limit and a separate one-link calculation. This is a new application developed here.
source: https://hexagonmath.org/2612.07056v2 §4.3, §§6.3–6.4 (motivation for conditioning, exceptional sets and logarithmic tails only) | Companion derivation in line-holonomy.md, Why it works
found: 2026-12-26
---

## Statement

CHECKED by hand, conditional on the following laws. Work with unit quaternions $H,G$. For each word, given all variables except its selected links, it is an ordered product of $n$ (respectively $m$) independent SU(2) variables, up to fixed translations and inversions. Each link has Haar density proportional to $\exp(\kappa\,\operatorname{Re} g)$ after translation, $0\le\kappa\le A$. The other word is fixed under this conditioning. The two selected sets are disjoint. The two words need not be independent.

Define
$$D=\tfrac12(1-\operatorname{Re}(HGH^{-1}G^{-1}))=|\operatorname{Im}H\times\operatorname{Im}G|^2,\qquad
C_1=1+A/2,\quad C_n=1+\frac{3A}{4(n-1)}\quad(n\ge2).$$
For $u\ge0$, $0<s<1$, $L\ge0$,
$$P(D\le u)\le\min(1,2C_n C_m u),\quad
E D^{-s}\le\frac{(2C_n C_m)^s}{1-s},\quad
E(-\log D-L)_+\le 2C_n C_m e^{-L}.$$
For the four-dimensional Wilson law at $\beta\ge0$ and periods at least three, take $A=6\beta$. Within each selected set require no two links on one plaquette and each link used once, absent from the other word. The bound is uniform already at $n,m\ge 1+6\beta$ with $n,m\ge2$. In particular $2C_n C_m\le49/8$. Straight winding lines in two directions based at the same site qualify.

## Why it works

CHECKED. Conditional on the complement of one set the word has density
$$f(g)=\sum_{d\ge1} d\,b_d\chi_d(c^{-1}g),\qquad b_d=\prod_i a_d(\kappa_i),\quad a_d=I_d/I_1,$$
where $c$ is fixed. At a zero tilt use $a_d=0$ for $d>1$. The [line calculation](line-holonomy.md) proves absolute uniform convergence and the adjacent Bessel ratio bound. Put $S=\sum_{j\ge0}(2j+1)b_{2j+1}$.

1. For a fixed unit imaginary axis $v$, push $g$ to $gvg^{-1}$ on the sphere. Average the density over the right circle fixing $v$. In dimension $d$ the circle weights are $d-1,d-3,\dots,1-d$. The average projects onto a line for odd $d$, zero for even $d$. Each surviving averaged character is bounded by one. The density relative to uniform sphere probability is thus at most $S$. The variable $|\operatorname{Im}g\times v|^2=(1-v\cdot(gvg^{-1}))/2$ is uniform on $[0,1]$ under Haar, giving a conditional bound $Su$.
2. For the other word, average the series over conjugacy classes. Schur averaging changes $d\chi_d(c^{-1}g)$ to $\chi_d(c^{-1})\chi_d(g)$. Dividing by $\sin^2\theta=|\operatorname{Im}g|^2$ cancels the Haar factor. The integral $(2/\pi)\int_0^\pi\chi_d(\theta)\,d\theta$ equals two for odd $d$ and zero otherwise, by the same weights. Thus $E|\operatorname{Im}g|^{-2}\le2S$. The integrable Haar singularity permits termwise integration.
3. For one link the Bessel recurrence telescopes to $S=\kappa I_0/(2I_1)=1+\kappa I_2/(2I_1)\le1+A/2$. For $n\ge2$, $A>0$, the product of the reciprocal adjacent-ratio bounds for indices $1,\ldots,2j$ is at least $1+2j(j+1)/A$. Hence
$$S-1\le\sum_{j\ge1}(2j+1)(1+2j(j+1)/A)^{-n}
\le\frac32\int_0^\infty (1+2t/A)^{-n}dt.$$
Use the adjacent intervals $[j(j-1),j(j+1)]$ of length $2j$ and $2j+1\le3j$. Haar handles $A=0$.
4. Condition first on everything except the $H$ links, with $v=\operatorname{Im}G/|\operatorname{Im}G|$. This costs $C_n u/|\operatorname{Im}G|^2$. Average using step 2 for the $G$ links. No product law of the words was used. Integrating the resulting bound gives the log estimate. For the negative moment, $D$ stochastically dominates a uniform variable on $[0,1/(2C_nC_m)]$.

CHECKED independent single-link calculation for step 1. Haar on $S^3$ splits into two orthogonal planes with squared transverse radius $z$ uniform and two independent uniform angles. If the tilt axis has squared transverse fraction $p$, angular integration weights $z$ by $I_0(\kappa\sqrt{pz})I_0(\kappa\sqrt{(1-p)(1-z)})$. Expand both series and integrate beta monomials. This gives a mixture with $P(N=k)$ proportional to $(\kappa^2/4)^k/(k!(k+1)!)$, $J\mid N\sim\operatorname{Bin}(N,p)$, $z\mid N,J\sim\operatorname{Beta}(J+1,N-J+1)$. As a uniform order statistic this dominates the minimum of $N+1$ draws. So $P(z\le u)\le (1+EN)u$ and $E[N(N+1)]=\kappa^2/4$ gives $EN\le\kappa/2$.

CHECKED arithmetic. [SpinBounds.lean](../work/2026-12-26/b10/SpinBounds.lean) and its log cover the integer cost sum, rational ratio step, telescoping alternative and final constant. For the alternative set $X=A+2j(j+1)$, $Y=A+2j(j-1)$, $k=n-1$. Then
$$4k(2j+1)Y^k\le3X(X^k-Y^k).$$
This follows by summing the $k$ terms of the power difference with $X\ge Y$, and gives the same $3A/(4k)$ by telescoping reciprocal powers. The Lean statement clears a common denominator and uses $X=Y+4j$ in these units. It does not formalize the integrals.

CHECKED box consequence. On a side-$d$ periodic four-dimensional box with $d\ge\max(3,1+6\beta)$, take the two winding lines in directions 1 and 2 based at each site $(i,i,k,l)$, all three indices modulo $d$. This gives $N=d^3$ pairs. Each selected directed link is used by just one pair. Lines may meet at vertices and plaquettes may couple them. Write $D_i$ for each pair's commutator variable. For any specified $r$ pairs,
$$P(D_i\le1/100\ \text{for all those pairs})\le (49/800)^r.$$
In the proof above multiply by the indicator of the other events. It survives both conditional integrations, so each pair costs at most $49/800$ and can be removed. A union bound at $r=\lceil N/2\rceil$ gives $2^N(49/800)^r\le2^{-N}$. The [box calculation](../coverage/2026-12-26.md) gives the pressure cost and its limitations.

## Limits

CHECKED. At independent Haar the slope at zero is exactly two by conditioning and $E|\operatorname{Im}G|^{-2}=2$. For U(1) the commutator is the identity and $D=0$. Allowing $G=H$ breaks the fresh-link premise. For short words the constants grow with coupling. The argument concerns unweighted Wilson probability. A signed insertion, an adaptive choice of the second loop using the first, or an exceptional-set cost multiplied by the whole volume needs additional bounds.

## Tried on

- Yang–Mills mass gap (2026-12-26) · CHECKED for the stated loop event, open for the pressure estimate. At length at least $1+6\beta$ the expected excess of the logarithmic loss above $L$ is at most $(49/8)e^{-L}$ on either torus. Try it for a gauge-invariant boundary comparison with a singular factor $D^{-s}$, $s<1$. Reject immediately if the comparison needs $s\ge1$ because even Haar fails, or if the compared weights destroy conditional freshness. An independent gauge-trivial slow sector leaves this estimate unchanged.
