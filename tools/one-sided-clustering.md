---
name: Lifting scalar clustering through one exterior factor
does: Turn scalar covariance control in a buffer into an operator norm estimate while charging the size of just one exterior support.
use_when: Two boundary operators remain matrix valued after a common interior expectation and at least one admits a local expansion.
kind: decay-and-gaps
field: Quantum statistical mechanics
status: proved
checked: Codex checked the matrix element argument and a sharper block norm bound, without verifying the cited decay estimates.
source: https://arxiv.org/pdf/2612.37553v1 Appendix A, pp. 12–15, Lemma A.2 and (A12)
found: 2026-12-31
---

## Statement

PROVED. On finite tensor products of spins of dimension $d$, take consecutive intervals $A,B_1,B_2,B_3,C$, with $B=B_1B_2B_3$. Let $E_B$ average over a state $\omega$ of $B$ alone, leaving $A,C$ untouched. Assume
$$|\omega(VY)-\omega(V)\omega(Y)|\le f\|V\|\|Y\|$$
for all complex operators supported on $B_1,B_3$ respectively. If $U=\sum_{S\subset A B_1}U_S$ with each term supported on $S$, and $W$ is supported on $B_3 C$, then
$$\|E_B(UW)-E_B(U)E_B(W)\|\le f\|W\|\sum_S d^{2|S\cap A|}\|U_S\|.$$
Use operator norms. The paper relaxes the weights to $d^{2|S|}$ and takes the infimum over decompositions.

## Why it works

CHECKED. Compress $W$ between two arbitrary unit vectors on $C$. This gives an operator on $B_3$ of norm at most $\|W\|$, so each of the $m^2$ blocks in the $A$ indices of one term, $m=d^{|S\cap A|}$, costs at most $b=f\|W\|\|U_S\|$. Triangle inequality proves the estimate.

CHECKED refinement. An $m$ by $m$ operator block matrix with block norms at most $b$ has norm at most $mb$. Indeed a pairing on block vectors $x,y$ is bounded by $b\sum_i\|x_i\|\sum_j\|y_j\|\le mb\|x\|\|y\|$. Thus $d^{|S\cap A|}$ suffices. This improvement is mine.

## Limits

CITED in the paper are the scalar clustering inputs. A finite support cost can still be exponential in cut area. The estimate alone gives neither pointwise ratios nor uniformity in temperature. One can swap ends, using the cheaper decomposition.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, worth testing only after compression. Expand a **single** gauge-invariant end of an isolated slab into summable representation blocks and leave the other in operator norm. Reject if the sum with the block dimension factor diverges as the cutoff is removed. CHECKED a literal spin-slice substitution fails because a Wilson link has unbounded representation dimension. No bound on the compressed remainder or the needed nonabelian scalar covariance is established.
