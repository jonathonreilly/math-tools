---
name: Majorization from exclusive replacement classes
does: Control all top-probability sums for sampled permutations by a reciprocal deletion bound.
use_when: Deleting different positions can give the same pattern but a replacement point can serve only one deletion class.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: Codex checked the incidence count, finite normalization and top-mass argument.
source: https://arxiv.org/pdf/2612.37519v1 pp. 3–5, Lemmas 2.1–2.4 and Claims 2.3, 2.5
found: 2026-12-31
---

## Statement

PROVED. Let $\mu$ be a probability on $[0,1]^2$ with both marginals uniform. Order $n\ge2$ independent samples by first coordinate and rank their second coordinates. Write $p_\pi$ for the permutation law and $q_\tau$ for size $n-1$. Let $\pi-i$ delete position $i$ and rerank. For $p_\pi>0$,
$$\frac{p_\pi}{n}\sum_i\frac1{q_{\pi-i}}\le1.$$
Thus $p$ is majorized by $q$ padded with zeros. All Rényi entropies of orders $0$ through $\infty$ are nondecreasing with sample size.

## Why it works

PROVED. In a host permutation of size $m\ge n$, let $F$ be the occurrences of $\pi$, $N_\tau$ the number of occurrences of $\tau$, and $d(T)$ the number of members of $F$ containing $T$ of size $n-1$. Group positions into classes $B$ of equal deletion pattern $\tau_B$. Each class is an interval (a run of consecutive values in monotone order). For fixed occurrence $S$ and replacement point $x$, only one class can yield another occurrence. Indeed the new position of $x$ belongs to the removed position's class. Replacements in two different classes would leave each other's positions unchanged, so deleting both original points and inserting $x$ would realize two different patterns on the same set.

CHECKED. Therefore $\sum_B |B|^{-1}\sum_{i\in B}d(S-i)\le m$. Summing over $S$ gives squares of degrees. For each class their sum is at least $(|B||F|)^2/N_{\tau_B}$ by Cauchy. Thus $|F|\sum_i1/N_{\pi-i}\le m$. Divide counts by their binomial sample counts to get the displayed inequality with right side $m/(m-n+1)$, then pass to hosts converging to $\mu$. Given a uniform deletion result $\tau$, the conditional probabilities of any $r$ original patterns together are at most one and sum over $\tau$ to at most $r$ by the bound. Weighting by $q$ proves the top-$r$ assertion.

## Limits

CITED input is approximation by finite hosts and Schur concavity. I did not check the paper's separate growth rates. A deletion kernel alone lacks the reciprocal bound.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no clear use. A local link change can affect several overlapping loops, violating the exclusivity needed for this counting proof.
