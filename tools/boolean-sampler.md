---
name: Uniform lower sampling by random subset sums
does: Turn random binary averages into a simultaneous lower bound at every offset of a large group.
use_when: The test is nonnegative and the starting point can depend on the random shifts.
kind: concentration
field: Geometry of numbers
status: proved
checked: CHECKED by Codex by deriving a parameterized finite bound and checking the offset quantifier
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-single-lattice-covering-bound-of-order-n-log-n-September-23-2026/paper.pdf §3, uniform Boolean sampling lemma
found: 2026-12-22
---

## Statement

**PROVED** For all sufficiently large real $b$, let $H$ be a finite abelian group with $\log |H|\le b^4$, $0\le g\le e^{b^{0.65}}$, uniform mean $\mu\in[1/2,2]$, and $s\in[b^{0.69},b]$ an integer. With independent uniform $w_i\in H$, except with probability at most
$e^{-cb^{0.69}}+b e^{-cb^{0.59}/2}$ for $c=(\log2)/8$,
$$
 \min_{x\in H}2^{-s}\sum_{\epsilon\in\{0,1\}^s}
 g(x-\textstyle\sum_i\epsilon_i w_i)\ge(1-3b^{-1/10})\mu .
$$

## Why it works

**CHECKED** Finite recipe for $s=k+j$. With $x$ also uniform, different labels in the first $k$ shifts give pairwise independent samples by solving for one differing shift and $x$. For $0<d<1$, the fraction missing $(1-d)\mu$ is at most $\beta$ except with probability $2^{-k}\operatorname{Var}(g)/(d^2\mu^2\beta)$. Count good labels through $j$ further shifts by $N_0=1_{\rm good}$, $N_{i+1}(x)=N_i(x)+N_i(x-w)$. For $\theta,t>0$ the potential $\Phi_i=E_x e^{-\theta N_i(x)}$ has conditional next mean $\Phi_i^2$. Markov and iteration give
$$
 \min_x N_j(x)/2^j\ge
 \frac{-\log(\beta+e^{-\theta})-(1-2^{-j})t-2^{-j}\log|H|}{\theta}
$$
except for additional probability $je^{-t}$. Multiply by $(1-d)\mu$. Take $k=\lfloor s/2\rfloor,d=b^{-1/10},\beta=e^{-cs},\theta=cs/2,t=d\theta$.

## Limits

**PROVED** Count all labels, including collisions. The test must be fixed before sampling. Large-$b$ thresholds are unspecified. The proof needs no mutual independence of all subset sums. I did not verify the subsequent folded Gaussian hierarchy.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), untested for averaging discrete center twists. Check first that the averaged quantity still bounds the untwisted trace in the required direction. Sampling among twists cannot by itself bound the common neutral contribution.
- **ARGUED** Covering Euclidean balls (2026-12-22), test whether the averaging loss permits a linear density. A logarithmic cost already in the section covering would survive this step.
