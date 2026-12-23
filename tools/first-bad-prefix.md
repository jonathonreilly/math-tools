---
name: Survival of certified paths with an uncontrolled bad subtree
does: Bound the chance that any accepted path survives by charging only its first bad step.
use_when: Independent tests occur by level, witnesses share prefixes and a single error may have unboundedly many continuations.
kind: computation-to-proof
field: Probability and proof verification
status: proved
checked: CHECKED by Codex by summing ordered pairs of paths and bounding bad first encounters before counting descendants.
source: [137 · composition lemma](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000137-collisions-unlikely-np-hard/tex/samplers.tex#L1-L47) [137 · single-exception lists](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000137-collisions-unlikely-np-hard/tex/heads.tex#L25-L39)
found: 2026-12-22
---

## Statement

**PROVED.** Fix a finite process of depth $d$ with conditional answer laws $D_h$ at histories $h$ of positive probability. The probability of accepting the final history is $\alpha$. At each such history, tokens have weights in $[0,1]$, the maximum over their possible proofs. Good tokens have unique answers on positive proofs, total weight at least $1-\epsilon$, and weight per answer at most its $D_h$ probability. Bad tokens have total weight at most $\epsilon$, $0\le\epsilon\le1$. The partition need not be decidable. Test each token against a uniform threshold attached to its **entire token prefix**. At each depth thresholds are pairwise independent on distinct prefixes, independent across depths. A proof passes when its assigned weight meets the threshold. Then
$$
\frac{\alpha-d\epsilon}{d+1}\ \le\ \Pr[\text{some passing reply has an accepting history}]\ \le\ \alpha+d\epsilon.
$$
Continuous thresholds work. The source uses uniform grids matching the weights.

## Why it works

**CHECKED.** Good paths inducing any one history have total product weight at most that history's probability. Total good mass is at least $(1-\epsilon)^d$, so accepting good mass $W$ lies in $[\alpha-d\epsilon,\alpha]$. The event of a first surviving bad edge costs at most $\epsilon$ at each level since its good prefix carries total mass at most one. Ignore all its descendants. For $X$ surviving accepting good paths, $\mathbb E X=W$. For each first path group partners by common prefix length $j$. After separation the two tests use different arguments forever, even if answers merge. The partner's suffix weights sum to at most one per $j$. Thus $\mathbb E X^2\le(d+1)W$, and Cauchy–Schwarz finishes.

**PROVED · one local counting trick.** In a universe of size $N$ with a nonempty subset of size $s$, test ordered length-$t$ lists with repetitions at weight $1/(t s^{t-1}N)$ per list, requiring membership proofs for all but one position. Each outside element is the unique exception in $t s^{t-1}$ lists and receives weight $1/N$. All-inside lists together cost $s/(tN)\le1/t$. This is a subdistribution on outside elements. Giving the choice of position its own lottery destroys the saving.

## Limits

Unique answers for good tokens and a common random test for all proofs of the same token matter. Reusing a threshold per answer can destroy independence after a split. This is a probability estimate. It cannot validate an individual mathematical proof in place of a kernel.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as bookkeeping.** In a positive multiscale expansion with an exceptional branch, bound mass to the first bad block before enumerating its descendants. Check whether the good continuation kernels are subprobabilities and whether the per-level errors are summable. Signed polymer coefficients or a fixed positive error at every mesh scale defeat this argument.
