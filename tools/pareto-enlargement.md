---
name: Pareto multipliers with a uniform whole-ball estimate
does: Enlarge a finite L1 space by almost additive vectors whose averages recover old vectors while the whole ball stays close in measure.
use_when: The number of new directions needed for averaging is unknown when the distribution must be fixed.
kind: construction
field: Probability and Banach geometry
status: proved
checked: CHECKED by Codex by integrating the maximum tail and resampling one group, including the normalization cost.
source: [Finite enlargement and heavy tails](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-asymptotic-moduli-in-a-Daugavet-subspace-of-L1-September-27-2026/build/sections/construction.tex#L59-L296)
found: 2026-12-22
---

## Statement

PROVED · Quantitative Kadets–Werner construction. On a product of independent uniform $(0,1)$ coordinates, take a nonzero finite-dimensional real $L^1$ subspace $G$ using finitely many coordinates, $m\ge1$ unit vectors $u_k\in G$, and $0<h<1$. For some $1<p\le3/2$, $s=(p-1)/p$, and finite $n$, use fresh independent $V_{kj}$, $v_{kj}=u_ksV_{kj}^{-1/p}$. These are unit vectors, $\|w+v_{kj}\|_1\ge2-h$ for every old unit $w$, and $\|u_k-n^{-1}\sum_jv_{kj}\|_1\le h$. Each $g$ in the unit ball of their span with $G$ has an old ball point $\psi_0$ with $\Pr(|g-\psi_0|>h)<h$.

## Why it works

For $f=sV^{-1/p}$, $Ef=1$. For independent differences $Y_j=f_j-f_j'$ and $Z=\sum a_jY_j$, $A=\|a\|_p$,
$$
E|Z|\ge A/54,\qquad \Pr(|Z|>u)\le10(sA/u)^p.
$$
Truncate each term at $u$. Symmetry leaves zero means and integrating the tails gives constant $2+4/(2-p)\le10$ including the union bound. Conversely $f>u+2s$, $f'\le2s$ give tail at least $(s/u)^p/18$ for $u\ge s$. For $u\ge sA$ independence gives the maximum tail at least $(sA/u)^p/36$. Averaging the largest term's sign shows $E|Z|$ dominates the expected maximum. Integration yields $A/(36p)$.

Write $g=x+\sum_k u_k z_k$ with $x\in G$, $z_k=\sum_j a_{kj}f_{kj}$. Resampling group $k$ gives $E|z_k-z_k'|\le2$, so each coefficient norm is at most 108. Choose $r,q>0$ with $mq<1$ and $mq+[2mr+(1-mq)^{-1}-1]/h<h$. Take $p$ near one so $10(108s/r)^p<q$ and $2[(s/c)^p+c]<h$ for fixed $0<c<h/4$. The latter bounds overlap with an old vector by splitting at $f=c$. Freezing a copy gives constants $c_k$ with $\Pr(|z_k-c_k|>r)<q$. On joint success $|g-\psi|\le r\sum|u_k|$ for $\psi=x+\sum c_ku_k$. Independence gives $\|\psi\|\le mr+(1-mq)^{-1}$. Project radially to the old ball and apply Markov on success to get the displayed choice of error. Only now choose $n$ by the $L^1$ law of large numbers.

## Limits

Approximation is in probability. A single new spike can have almost zero typical value and unit norm. No efficient sample bound is promised.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED Useful only as a falsifier of typical-set arguments. Test whether the discarded density has uniformly small integral, even when its probability under the reference goes to zero. No Wilson estimate obtained.
