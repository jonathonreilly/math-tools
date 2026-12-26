---
name: Coordinate-dependent stopping in a tree mass bound
does: Recover a sum of inverse scale exponents from uniform one-step ball estimates with anisotropic thresholds.
use_when: Different coordinates stop separating children at different generations and using a single stopping time loses dimension.
kind: multiscale
field: Fractal geometry
status: proved
checked: CHECKED the abstract mass iteration and asymptotic sums by hand. The arithmetic estimates supplying the input for the paper were not fully checked.
source: https://arxiv.org/pdf/2612.40027 §4, Lemmas 4.8–4.9 and Proposition 4.10, pp. 17–19
found: 2026-12-26
---

## Statement

PROVED in a rational tree. CHECKED extraction. Give paths in a finitely branching tree a probability law and a measurable limit in $\mathbb R^d$. Let $A_i(B)$ mean that the set of possible limits through the sampled level-$i$ vertex meets ball $B$ of radius $R$. Suppose $K,c_j>0$ are fixed and uniformly at all positive-mass level-$i$ vertices $v$, as $i\to\infty$,
$$-\log g_j(v)=c_j K i\log i+O(i\log\log(i+3)).$$
For every nonempty $J$ such that $R\le g_j(v)$ for $j\in J$, suppose
$$\Pr(A_{i+1}(B)\mid v)\le\exp(-|J|K\log i+O(\log\log(i+3)))$$
uniformly in $B,v,J$. Then the image measure gives every full-measure Borel set Hausdorff dimension at least $\sum_j 1/c_j$. The paper has $c_j=1+w_j$.

## Why it works

CHECKED. Set $T=\log(1/R)$ and $m_j=\lfloor(1-\epsilon)T/(c_jK\log T)\rfloor$ for fixed $0<\epsilon<1$. At each sufficiently late $i$ use precisely $J_i=\{j:i\le m_j\}$ until empty. The uniform asymptotic ensures each selected threshold exceeds $R$. Events decrease, so summing the conditional estimate over just the parents meeting the ball multiplies the previous bound. The negative log gain is
$$K\sum_j\log(m_j!)-O(\max_j m_j\log\log(\max_j m_j+3))
=(1-\epsilon)T\sum_j c_j^{-1}+o(T).$$
Finite initial levels cost a constant. Use the ball bound at every smaller exponent and let $\epsilon$ decrease. In the paper disjoint boxes around children have width $g_j$ in each coordinate. For active coordinates a ball and descendant tails cover only a bounded number of such widths.

## Limits

The product is of conditional bounds, without independence. Pathwise asymptotics with nonuniform starting levels do not justify the uniform ball estimate.

## Tried on

- Yang–Mills (2026-12-26). No immediate use seen. A nested event and conditional suppression at each active scale would have to be furnished independently.
