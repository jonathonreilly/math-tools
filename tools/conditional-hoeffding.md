---
name: Conditional operator Hoeffding test
does: Amplify local adjoint inequalities into a tail bound uniform over entangled inputs and correlated channel labels.
use_when: Each block has a witness with the right sign after conditioning on all the other labels.
kind: concentration
field: Quantum information
status: proved
checked: CHECKED by Codex (deriving the conditional elimination and constructing a shared-sign failure for marginal positivity). The Ising phase estimates were not checked.
source: https://hexagonmath.org/2612.07494v1 §§2.2–2.3 and 5.2, conditional operator moments
found: 2026-12-27
---

## Statement

PROVED. Take $m$ disjoint finite-dimensional cells, Hermitian contractions $A_j$ on them and an input-independent random vector $s$ of classical labels. Let $\Phi=\mathbb E_s\bigotimes_j\Phi_{j,s_j}$ for local completely positive trace-preserving maps. If almost surely
$$
\mathbb E[\Phi_{j,s_j}^*(A_j)\mid s_{-j}]\succeq0\quad\text{for each }j
$$
with $s_{-j}$ all other labels, then for $t,b\ge0$,
$$
\Phi^*(e^{-t\sum_j A_j})\preceq(\cosh t)^m I\preceq e^{mt^2/2}I,\qquad
\Pr_{\Phi(\rho)}\{\textstyle\sum_j A_j\le-bm\}\le e^{-mb^2/2}
$$
for every input state $\rho$. Reference systems may be included by identity channels. The probability measures the spectral projection for the indicated commuting sum.

## Why it works

CHECKED. The chord on $[-1,1]$ gives $e^{-tA_j}\preceq\cosh(t)I-\sinh(t)A_j$. Each adjoint is positive and unital. Fixing all other labels leaves a tensor product of positive factors on the other cells. Taking the remaining conditional expectation removes one cell at cost $\cosh t$. The hypothesis for the marginal law follows by conditioning again on fewer labels. Iterate before evaluating any input, then apply exponential Markov with $t=b$.

PROVED way to build a witness. For one fixed root channel $\Psi$ let $V$ be the span of its Kraus matrices. If $LV\subseteq V$, then for some $C\ge0$ the map $C\Psi-L\Psi(\cdot)L^\dagger$ is completely positive. Indeed its two Choi terms have nested supports by vectorizing the Kraus matrices. On the larger support conjugate the smaller Choi matrix by the inverse square root of the larger and take the norm for $C$. For any effect $P$ on root and neighbours, $W=CP-L^\dagger PL$ has positive root adjoint, also after channels on the neighbours. Divide by $\max(1,C+\|L\|^2)$ to get a contraction. For variable channels check the **conditional** inequality for the same observable.

CHECKED separation. If a target has mean of the sum at most $-m\epsilon$ and variance at most $Km$, the threshold $-m\epsilon/2$ accepts it with probability at least $1-4K/(m\epsilon^2)$ and every competing output with probability at most $e^{-m\epsilon^2/8}$.

## Limits

CHECKED. Marginal signs do not suffice. Have every cell prepare the same fair random eigenstate of a two-outcome observable with eigenvalues $\pm1$. Each marginal adjoint mean is zero while the sum is $-m$ with probability $1/2$. Overlapping tests or arbitrary joint quantum noise invalidate the tensor elimination.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, untested. For disjoint coarse cells, try conditioning on the entire exterior and proving a one-sided witness for a proposed terminal randomization of the transfer kernel. A shared boundary holonomy that reverses the conditional sign kills the argument immediately. A uniform tail for one statistic still requires a separate bridge to full spectral purity.
- Quantum local testability (2026-12-27). ARGUED, untested under noisy observation. First check whether a disjoint subset of tests retains a constant soundness defect and a sign valid under every exterior label.
