---
name: Testing for a neighbor through an unknown rotation
does: Bound the overlap of two laws using conditional radial predictions that do not require observing the aligning rotations.
use_when: After conditioning on a hidden field, independent patches predict vectors with a known scale and an unknown orientation.
kind: comparison
field: Lattice gauge theory and hypothesis testing
status: conditional
checked: Gaussian square completion and test budget by hand, finite rational identities in Lean. Analytic application argued by Codex
source: Local derivation in ../work/projected-seam.md §§2–6, follow-up to a separator test motivated by https://hexagonmath.org/2612.07822v1 §8
found: 2026-12-26
---

## Statement

ARGUED. Local extension. Two laws $P,Q$ on the same observations may have different hidden variables. In each law condition on an exterior, possibly including hidden variables, that fixes $m$ observed pairs of predicted radii $(r_i,r'_i)$ in $[0,\infty)^2$. Observed nonnegative responses $R_i$ must be conditionally independent. Let $F_r(a)=\Pr(|r e_1+6G|\le a)$ for standard normal $G$ in three dimensions. Fix $d>0$ and put
$$\eta=\inf_{s\ge0}[F_s(s+6)-F_{s+d}(s+6)].$$
Call a pair active when $|r_i-r'_i|\ge d$ and set $a_i=6+\min(r_i,r'_i)$. Suppose the following hold.

- Under $P$, the probability of having fewer than $m/2$ active pairs is at most $p$.
- Except on exterior events of probabilities $b_P,b_Q$, at most $\eta m/64$ active responses in each law have conditional probabilities of $R_i\le a_i$ differing by more than $\eta/4$ from their forecasts $F_{r_i}(a_i)$ under $P$ or $F_{r'_i}(a_i)$ under $Q$.

Then $\eta>0$, and the overlap of the **observed** laws obeys
$$\int\min(dP,dQ)\le p+b_P+b_Q+2e^{-m\eta^2/512}.$$
This statement and the lattice application are derived here. The source paper uses different separators.

## Why it works

CHECKED by hand. At any positive threshold the radial probability decreases strictly with the shift by slicing a ball along the shift. The gap in the infimum tends to $\Phi(1)-\Phi(1-d/6)>0$ at infinity, where $\Phi$ is the standard normal CDF. Use continuity on the rest. On active coordinates score the threshold indicator minus the average of the two forecasts, multiplied by $\operatorname{sgn}(r'_i-r_i)$. Choose $P$ when at least half the pairs are active and the total score is positive. On good exteriors with enough active pairs the conditional expected total has the correct sign with magnitude at least $\eta m/16$. Each reliable active term pays $\eta/4$, and each unreliable one costs at most one. A conditional bounded-sum bound for scores in $[-1,1]$ gives the exponential term. The overlap is at most the sum of the two errors.

Here is the local source of the forecast. For a Wilson square with four directed links, fix the five other staples per link. In a near-identity frame put $z_i=\sqrt\beta\operatorname{Im}x_i$, $v_{ij}=\sqrt\beta\operatorname{Im}w_{ij}$ for the links and their staples. The local quadratic energy is $(|\sum z_i|^2+\sum|z_i-v_{ij}|^2)/2$. The vector $9\sum_i z_i-\sum_{i,j\le4}v_{ij}$ has covariance $36I$ and mean $\sum_i v_{i5}$ in this Gaussian. The four hidden fifth paths multiply to the neighboring plaquette up to conjugation. Its scaled imaginary magnitude predicts the mean length with small error, regardless of rotation. [Full argument](../work/2026-12-25/b20/projected-seam.md) and [finite algebra](../work/2026-12-25/b20/ProjectedSeam.lean).

## Limits

The choices of thresholds and scores must be observable. Conditional independence must hold before excluding bad sampled observations. A vanishing separation $d$ loses the uniform gap. The lattice argument needs control of a fraction of bad patches with exponential probability, which a one-patch moment alone does not give. The constants in its asymptotic conclusion are qualitative.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Failed as a route to high exchange overlap, useful as a rejection test. On the periodic four-dimensional $SU(2)$ Wilson law with plaquette weight $\exp[\beta(\operatorname{ReTr}U/2-1)]$, normalized Haar links, spatial periods $L_i\ge4$, time period $n\ge3$, let $T$ be the one-step transfer after temporal Haar integration and equal splitting of the spatial action. For two independent period-$n$ loops let $A=T(x,y)T(x',y')$ and $B=T(x,y')T(x',y)$ at a seam. The [hand argument](../work/2026-12-25/b20/projected-seam.md) gives $\mathbb E\min(1,B/A)\le C e^{-c L_1L_2L_3}$ for all sufficiently large $\beta$ with absolute $c,C>0$. The crossed law is normalized by $Z_{2n}\le Z_n^2$. The first test on thicker slabs is whether a boundary observation still predicts a separated radius after all interior plaquettes have been hidden. Without that prediction this obstruction does not extend.
