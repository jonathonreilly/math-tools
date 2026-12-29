---
name: Finite dominance certificates for word potentials
does: Certifies a continuous inequality for all finite compositions by checking finitely many rounded states and successors.
use_when: One coordinate gets worse when rounded up and a ratio is monotone only on reachable states.
kind: computation-to-proof
field: Proof complexity
status: proved
checked: CHECKED by Codex for the one-ratio test, inductive cover and order of the monotonicity comparison.
source: https://hexagonmath.org/2612.07650v1 §§2, 4, Lemma 4.1 and Proposition 4.3, pp. 5, 7–8 and Appendix B, p. 14
found: 2026-12-28
---

## Statement

**PROVED** independently of the quoted proof-system implications. Fix integer \(d\ge1,\ c\ge1\) and finitely many levels \(j=0,\ldots,N\), \(P_0=0,\ P_j\ge0,\ 1\le\theta_j\le c,\ v_j=\max(c,P_j)\). From \(e=(1,0,1,0)\) prepend letters via
\[
T_j(A,L,D,m)=(\max(v_j,\theta_j A),\,\theta_j A,\,1/v_j+D/\theta_j,\,m+1).
\]
Use states \(A,D>0,\ L\ge0,\ m\) a nonnegative integer. Define
\(Q_1=ALd/(A+Ld),\ Q_2=A(1+md)/(AD+md),\ Q=\max(Q_1,Q_2)\).
Let \(s\preceq t\) mean smaller or equal \(A,L,m\) and larger or equal \(D\). Call a state done if \(L>0,\ Q_1\ge\theta_0/c\).

Suppose a finite set \(S\) of such states satisfies both tests.

1. At every \(s\in S\) some level has \(P_j\le A_s,\ \theta_j\le cQ(s)\).
2. For each \(t\in S\cup\{e\}\) and every \(j\), either \(T_j t\) is done or \(s\preceq T_j t\) for some \(s\in S\).

Then every state of a nonempty word satisfies, for every \(a,b\ge0\),
\[
\min_j\max(P_j b,\theta_j a/c)\le\max(Ab,Qa).
\]

## Why it works

**CHECKED.** Testing \(b=1,a=A/Q\) shows that the continuum condition is precisely test 1. All updates preserve the order. Reachable nonempty states have \(0<L\le A\) and \(AD\ge1\) because \(A'\ge v_j\) and \(D'\ge1/v_j\). On them done persists as \(A,L\) can only increase. Thus every nonempty word is done or above a certificate. For a done word use level zero. Otherwise move from a certificate to the true state by increasing \(A\), decreasing \(D\), **then** increasing \(m\). The first two steps cannot lower \(Q_2\), and its \(m\)-derivative has sign \(AD-1\) at the true \(A,D\). \(Q_1\) is monotone in \(A,L\). This transfers the witnessing level.

## Limits

**CHECKED.** Rounded states need not be reachable or satisfy \(AD\ge1\). Reordering the comparison can give a false monotonicity assertion. Existence of a finite certificate is not automatic. **CITED by the paper.** The application excluding formal proofs uses its Statement B. The two-sided threshold theorem additionally relies on external Statements A and C. Neither the cited Lean project nor the nine numerical calculations were replayed here.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED, open as a verification method.** For a proposed finite family of scale transitions, seek a dominance order, an absorbing good region and a finite cover by lower states. Test whether the actual Wilson update preserves that order including discarded interactions and keeps one common physical scale. If a successor depends on an untracked boundary law, or the cover equally certifies weak U(1), reject it. No such update has been established.
- **Alternation-trading bounds, ARGUED.** This can certify upper bounds on the calculus, not on the complexity of SAT itself. Failure of a rounded search is inconclusive.
