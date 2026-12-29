---
name: Recovering a sparse coefficient from reflected tables
does: Find one coefficient of a sum of two oppositely based sparse polynomials without decomposing the sum.
use_when: A Boolean table mixes monomials of present and absent coordinates and the desired interaction is large.
kind: computation-to-proof
field: Hypergraph cuts
status: proved
checked: CHECKED (Codex) by induction across two different budgets and checking the cut restriction. The full certificate algorithm was not replayed.
source: https://github.com/chrisblaschke/hypergraph-cut-certificates/blob/aa775ba248b1d006708c1a3d3a6d11d3d4ecfe84/paper/hypergraph-cut-certificates.pdf pp. 5–8, Lemmas 5–6 and Prop. 7
found: 2026-12-28
---

## Statement

PROVED. Let $f=A+RB$ on $\{0,1\}^m$ for real multilinear polynomials, $RB(x)=B(1-x)$, with at most $a,b$ monomials respectively including constants. If $4ab<2^m$, the coefficient of $x_1\cdots x_m$ in $A$ is recoverable in $2^{O(m)}\operatorname{poly}(a+1,b+1)$ arithmetic operations.

For a weighted hypergraph on a known set with at most $b$ distinct nonloop edges, query all cuts supported inside $E$ of size $m\ge2$. If $2^m>4b(b+1)$ these determine the weight of $E$, zero included. Indeed $-c=P+RP-\sum w_e$, $P=\sum w_e x^e$, and setting outside bits to zero gives budgets $b,b+1$.

## Why it works

PROVED. Return an interval $I(f;a,b)$. At zero variables use $\{0\}$ if $a=0$, $\{f\}$ if $b=0$, their intersection when both vanish and the real line when both are positive. For last-bit restrictions $f_0,f_1$ and all $0\le i\le a,0\le j\le b$, take the interval hull of the union of
$$I(f_1-f_0;i,j)\cap\big(I(f_1;a,b-j)-I(f_0;a-i,b)\big).$$
Use Minkowski differences. Choosing $i,j$ as the counts of monomials containing the last variable proves containment. Cache each coordinate as fixed zero, fixed one or differenced.

CHECKED. Two nonempty answers with budgets $(a,b),(c,d)$ coincide as singletons if $pt<2^m$ for $p=a+c,t=b+d$. Compare arbitrary surviving splits with sums $u=i+i',v=j+j'$. If $uv<2^{m-1}$ induction fixes the difference table. Otherwise both $(p-u)t$ and $p(t-v)$ are below $2^{m-1}$, so both restrictions are fixed. Taking hulls cannot undo this. Compare the budget with itself.

## Limits

CHECKED. A nonempty interval need not witness feasibility. Equality at the threshold really can fail. With $m=2,a=b=1$, $x_1x_2+(1-x_2)=x_1+(1-x_1)(1-x_2)$ has two possible top coefficients, one and zero. Exact arithmetic is required. PROVED a separate stability bound under **equal** cut tables. For each total edge mass at most $W$, the difference of weights at $E$ is at most $\sqrt6 W(4/5)^{m/2}$. It uses $\|P\|_1\|RP\|_1\ge(5/4)^m|P_E|^2$ for coefficient norms. No noisy observation guarantee follows.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no automatic sparsity of boundary twist polynomials. A dense small-block table with both budgets exceeding $2^{m/2}$ defeats the guarantee.
