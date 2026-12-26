---
name: Pointing an orbit after taking a logarithm
does: Amplify a coefficientwise congruence for weighted labeled actions to a stronger congruence for actual subgroups.
use_when: A generating series includes automorphism denominators and the desired count ranges over subgroups before conjugacy.
kind: counting
field: Equivariant stable homotopy
status: proved
checked: Codex derived the pointed normalization by counting based labelings and checked the valuation at two.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cyclic-Length-and-Chromatic-Fixed-Point-Loss-September-24-2026/Cyclic-Length-and-Chromatic-Fixed-Point-Loss-September-24-2026.pdf §4.2–4.3, scalar integrality and open-subgroup congruences
found: 2026-12-26
---

## Statement

PROVED. Let p be prime, U a topologically finitely generated pro-p group, X a finite continuous U-set and $X_0$ its underlying set with trivial action. For $Y=X,X_0$, put $B_Y=\sum b_j(Y)t^j$. Sum $1/|\operatorname{Aut}_U(T\to Y)|$ over isomorphism classes of equivariantly Y-labeled continuous j-element U-sets to get $b_j$. Suppose both series have p-integral coefficients and agree modulo p. Then for every $h\ge0$
$$
 \sum_{[U:V]=p^h} (|X^V|-|X|)\equiv0\pmod {p^{h+1}},
$$
summing over all open subgroups. This is a conditional combinatorial implication. The paper supplies the two series hypotheses for its constructed source and all its open subgroups.

## Why it works

CHECKED. A transitive labeled type of size n with automorphism order c contributes $\sum_k t^{kn}/(c^k k!)$. Multiplying and taking logs isolates $t^n/c$. Equivariant automorphisms fixing a point of a transitive set are trivial, so the n choices of basepoint yield $n/c$ distinct pointed types. Each is uniquely a subgroup V and a label in $Y^V$, by the based coset model. Thus $n[t^n]\log B_Y=\sum_{[U:V]=n}|Y^V|$. Now $B_X/B_{X_0}=1+pA$ with A p-integral of zero constant term. Every log coefficient is divisible by p since $q-v_p(q)\ge1$ even at two. Multiply by $n=p^h$.

## Limits

The integrality is substantial. U trivial and X a singleton gives $B_X=\exp t$. PROVED in the source via coinducing the groupoid of labeled sets to a common finite quotient, evaluating a pushforward, and comparing the restrictions after forgetting the action. I checked only the counting implication. Ordinary unweighted orbit counts have a different logarithm.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · A log can isolate connected objects, but divisibility gives no real upper bound on the Wilson pressure. No direct use.
