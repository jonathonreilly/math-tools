---
name: Stam transfer without transitivity
does: Turns common one-particle distance limits into a random empirical limit for a branching walk.
use_when: The walk depends on the starting point but all fixed starts share an asymptotic law.
kind: local-to-global
field: Probability
status: proved
checked: Codex used a fixed generation split and extended the argument to ancestral paths by hand
source: https://arxiv.org/pdf/2612.37297 Thm 1.1 p. 2 and Lemmas 3.1–3.2 pp. 5–7. Path question in §5 p. 12.
found: 2026-12-29
---

## Statement

PROVED. On a countable connected graph with distance \(d\) take a Markov kernel \(P\). Individuals independently have offspring of a common law with mean \(\rho>1\) and finite second moment. Children move independently via \(P\) from the parent. Suppose for every fixed start \(x\),
\((d(x,Y_n)-n\mu)/(\sigma\sqrt n)\Rightarrow\nu\)
for a single walk, with the same real \(\mu\), positive \(\sigma\), and probability law \(\nu\). Start one particle at \(o\). The sum of unit atoms at the corresponding normalized distances from \(o\) of generation \(n\), divided by \(\rho^n\), converges weakly in probability to \(W\nu\), where \(W=\lim Z_n/\rho^n\) and \(Z_n\) is population size. Each bounded continuous test converges in \(L^2\).

CHECKED · extension to the question in §5. Replace the endpoint by the path in \(C[0,1]\) obtained by linear interpolation of
\[
\left(\frac{i}{n},\frac{d(x,Y_i)-i\mu}{\sigma\sqrt n}\right),\quad 0\le i\le n.
\]
Assume that for each fixed start these single-walk paths converge in law for the uniform norm to a common probability law \(Q\). Put an atom at the analogous ancestral path from \(o\) of each generation-\(n\) particle. Then the normalized empirical measure converges weakly in probability to \(WQ\), with \(L^2\) convergence on each bounded continuous test of paths. This includes a common Brownian or reflected Brownian limit when supplied by the walk.

## Why it works

PROVED. The pair sum prices splitting at generation \(j\) by \(\rho^{-j}E[N(N-1)]/\rho^2\), for offspring count \(N\).

CHECKED by another decomposition. Center a test by its \(\nu\)-mean. Given generation \(j\), the independent normalized subtree totals have second moments at most \(4\|g\|_\infty^2\sup_m E[(Z_m/\rho^m)^2]\), finite by the offspring variance recursion. Hence expected conditional variance of their weighted sum is \(O(\rho^{-j})\). At fixed \(j\) every conditional mean tends to zero since changing the origin and time costs at most \((d(o,x)+j|\mu|)/(\sigma\sqrt n)\) besides a scaling tending to one. Dominate by \(2\|g\|_\infty Z_j/\rho^j\) in \(L^2\), then send \(j\) to infinity. Restore the constant and use a countable determining family.

CHECKED · path argument. Condition on the entire tree and positions through generation \(j\). For a fixed prefix \(o=x_0,\dots,x_j=x\) and \(n>j\), take the fresh length-\(n-j\) walk path from \(x\), multiply by \(\sqrt{(n-j)/n}\) and compose with \(t\mapsto (nt-j)_+/(n-j)\). The discrepancy from the concatenated normalized path is at most
\[
\frac{\max_{i\le j}d(o,x_i)+j|\mu|}{\sigma\sqrt n}
\]
in uniform norm, by the triangle inequality at the knots and linear interpolation. The time change tends uniformly to the identity, so tightness in \(C[0,1]\) makes its effect vanish in probability. The expected normalized sum in one subtree is the single-walk expectation by iterating the offspring mean. Its centered conditional mean therefore tends to zero. The variance bound and domination above use only the test's sup norm. Apply them on path space and use a countable determining family including the constant one.

## Limits

ARGUED. Endpoint convergence alone gives no path tightness here. The fixed-generation argument gives no rate or almost sure convergence. The quenched walk limits in §4 are separate inputs I did not verify.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no direct use. Even paths with disjoint genealogies reuse link variables. Conditional independence of the two futures fails in that representation.
- ARGUED · Almost sure Stam convergence on random trees (2026-12-29), open in §5. Test summability of the conditional bias with the split generation growing.
