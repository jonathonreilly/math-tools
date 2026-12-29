---
name: Ramification budget of a power-stable cover
does: Show a finite separable extension stable under a power substitution cannot branch over a nonzero finite point.
use_when: A functional equation closes a finite field of functions under substitution, and a fractional pole would force branching.
kind: rigidity
field: Function fields
status: proved
checked: CHECKED local index multiplication and the global finite sum by hand. No general mask closure or hypertranscendence checked.
source: https://github.com/pxawtyy/math/blob/8cfa7f518609080d224b51427bc765d32bd3c69a/Erdos28/papers/paper5/paper5.pdf Lemma 2.3 and §2.4, pp. 4–6
found: 2026-12-28
---

## Statement

PROVED. Let $k$ be algebraically closed, $d\ge2$ an integer nonzero in $k$, $K/k(u)$ finite separable. If the $k$-substitution $u\mapsto u^d$ extends to a $k$-embedding $K\to K$, then $K/k(u)$ is unramified over $k^\times$.

## Why it works

CHECKED. On the smooth projective model let $\pi$ be the map to the line and $\tau$ the induced endomorphism. Degrees in $\pi\tau=(\pi)^d$ give $\deg\tau=d$. Over the torus, $e_\pi(P)=e_\pi(\tau P)e_\tau(P)$. For $Q$ over $\alpha$, summing $e_\pi(P)-1$ over $\tau P=Q$ gives at least $d(e_\pi(Q)-1)$. Thus $R(\alpha)=\sum_{\pi Q=\alpha}(e_\pi(Q)-1)$ satisfies $\sum_{\beta^d=\alpha}R(\beta)\ge dR(\alpha)$. The total is finite by separability and must vanish.

## Limits

ARGUED. This controls indices away from 0 and infinity only. In positive characteristic one cannot infer a Kummer cover without controlling wild ramification there. Verify the actual embedding before invoking the lemma.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen. No finite algebraic cut-off family with exact power substitution is supplied.
