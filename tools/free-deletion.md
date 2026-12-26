---
name: Simultaneous witnesses for robustness under deletion
does: Upgrade a uniform one-coordinate delay moment to a bound on the gain from an optimally chosen fraction of deletions.
use_when: The disorder splits into independent incident streams and the candidate set can include the repair choices themselves.
kind: concentration
field: Random satisfiability
status: proved
checked: CHECKED by Codex on the witness inequality, the summable exponent and the pressure implication. The large explicit prefactors are taken from the paper.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Computing-the-Random-3-SAT-Threshold-September-27-2026/article.pdf §4.1 free-deletion moment and §4.5 robustness and soft signs
found: 2026-12-22
---

## Statement

PROVED. For $n\ge1$ let independent three-literal OR clauses arrive at rate one, sampling names uniformly with replacement and signs independently fairly. Deleting a name drops all incident clauses. Let $F_r$ be the first time no assignment after at most $r$ deletions works, capped at $20n$. A superscript $+v$ permits deletion of $v$ for free in addition. For $0\le r\le n$, $p=6/5$,
$$E(F_r^{+v}-F_r)^p\le2^{60},\qquad E|F_r-EF_r|^p\le2^{62}n,\qquad
\frac{EF_r-EF_0}{n}\le2^{53}(r/n)^{1/6}.$$

CHECKED reusable implication. For any random scores $H(D)$ nondecreasing under inclusion of deleted coordinates, put $F_r=\max_{|D|\le r}H(D)$, $F_r^{+v}=\max_{|D|\le r}H(D\cup\{v\})$. If each one-free gain has $p$-moment at most $M$ uniformly in $r,v$ for $p>1$, then
$$E(F_r-F_0)\le \frac p{p-1}(nM)^{1/p} r^{1-1/p}.$$
No independence of the gains is needed.

## Why it works

CHECKED. Pad a maximizing set to size $j$. Each of its $j$ members simultaneously has $F_{j-1}^{+v}=F_j$. Bound $j(F_j-F_{j-1})^p$ by the sum of the $n$ free gains to power $p$, take expectations and roots, and sum $j^{-1/p}$. For the formula take $H$ equal to the capped failure time with the fixed set removed.

PROVED input. For $n\ge2$ expose the rate $\ge1/8$ stream avoiding $v$. Its surviving candidates $U$ encode a deletion set and assignment, treating deleted literals as true. Let $q(U)$ be the chance that a fresh Poisson(60) list of random two-literal clauses kills the whole set. While $U$ survives, failure with no free deletion needs failure for both bit extensions. Their obstructing streams are disjoint Poisson thinnings. Repeats of $v$ cost at most $60/n$ per stream. The joint bound is $(q+60/n)^2$.

For $q\ge1/n$ in $[h,2h]$, $h=2^{-j}, j\ge1$, take $L=j+122$, $d=\lceil\sqrt{4L/h}\rceil$, $\ell=32Ld$. Discard the Poisson tail beyond $L$, costing $h/4$. Replace each pair by $d$ triples. Given all other tests, the residual common false fraction $x\le1/2$ costs at most $x^2-(1-e^{-dx^3})\le d^{-2}$ in the comparison, for total loss at most $h/4$ (see [test-lifetime](test-lifetime.md)). An interval of length $\ell$ supplies enough triples with probability at least $1/2$, hence kills $U$ with probability at least $h/4$.

Integrate the corresponding survival difference to bound expected bin time by $4\ell/h$. Independent subsequent intervals give a geometric tail. Integrate $p(p-1)u^{p-2}$ over $t,u\ge0$, $t+u<20n$, on failure by $t$ and free survival past $t+u$. Each bin costs $O(h^2(\ell/h)^p)$, summable since $2-3p/2=1/5$. Below $1/n$ the cap costs only $O(n^{p-2})$. Resample independent Poisson buckets assigned to the smallest name. Freeing that name dominates either version, giving the centered bound by martingale differences.

## Limits

The moment must persist with the existing adaptive budget included. A bound only for $r=0$ cannot be summed. The cap is used. For the SAT threshold $\alpha=\lim EF_0/n<20$, choose $\alpha<a_0<\min(a,20)$ and small fixed $\epsilon>0$. The bounds imply failure even after $\lfloor\epsilon n\rfloor$ deletions at time $a_0n$ with probability tending to one. At time $an$ every assignment then violates more than this many clauses, since one name per violated clause would repair it. Thus for penalty $\beta>\log(2)/\epsilon$ the limiting expected log partition function per name is negative. The constants make a poor numerical threshold estimator.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open only as a robustness test for bad blocks. Seek a monotone score for the persistence of a connected crossing after erasing cells and bound the gain from a free cell uniformly in all earlier erasures. A single pivotal bottleneck giving a macroscopic delay with nonvanishing probability kills the moment premise. No such score controlling the Wilson ratio has been established.
