---
name: One or two random arcs for an exact prescribed share
does: Obtain a constant chance of meeting two simultaneous valuation bounds with at most four new arc endpoints.
use_when: A random translate has the right mean but can succeed with arbitrarily small probability.
kind: construction
field: Fair division and additive combinatorics
status: proved
checked: CHECKED by Codex by conditioning on the diagonal sum of the four ranks and bounding every endpoint shift.
source: https://arxiv.org/pdf/2612.40953v1 Proposition 8 and Lemma 10, p. 8, Appendix C pp. 26–27
found: 2026-12-26
---

## Statement

PROVED. For nonnegative finite nonatomic Borel measures $\phi,\psi$ on an interval, and $0<\alpha<1$, give the first claimant at least an $\alpha$ share in $\phi$ and the other at least $1-\alpha$ in $\psi$, with at most six interior boundaries. In the exact cut and interval evaluation model this takes $O(1+\log(1/\min(\alpha,1-\alpha)))$ expected queries and terminates almost surely. With positive totals and $\alpha\le1/2$ the first share can have exactly $\alpha$ of $\phi$ and at most $\alpha$ of $\psi$ after normalization. For costs, exchange the outputs obtained with complementary shares.

To combine two complete interval partitions with relative weights $\lambda,1-\lambda$, apply the two-person split on each refinement cell with different recipients. Summing gives each person at least the weighted average of their two values, with at most seven times the sum of the original interval counts.

## Why it works

PROVED. Handle a zero measure by giving the whole interval to the other claimant. Relabel for the smaller share. While $\alpha<1/4$, bisect by $\phi$, retain the half of smaller $\psi$-mass, renormalize and double $\alpha$. If $\psi$ vanishes there simply cut the required share. Only two outer boundaries remain. On the retained interval use cumulative $\phi$ rank modulo one. Toss a fair coin for one of these offers, with independent uniform ranks $x,t_0,d_0$.

1. Offer the arc starting at $x$ of length $\alpha$.
2. Put $t=t_0\bmod\alpha$, $d=d_0\bmod(1-\alpha)$. Offer lengths $t,\alpha-t$ starting at $x,x+t+d$.

Accept if the $\psi$-mass is at most $\alpha$. Retry independently. The cumulative $\psi$-mass at rank $z$ minus $z$ is a periodic function $\xi$. Ambiguous ranks are countable and uniform endpoints avoid them almost surely. Arc excess is the endpoint difference of $\xi$.

CHECKED. Let $H$ be the upper half of $\xi$ by measure, splitting ties. If the one-arc probability is $p$, translating by $\alpha$ changes membership with probability at most $2p$ by equal crossing frequencies. For the unmodified parallelogram, ask that $x,x+t_0+d_0$ lie in $H$ and $x+t_0,x+d_0$ outside. Given their common pair sum $2x+t_0+d_0$, the first representatives $x,x+t_0$ are independent uniform. Conditional probabilities that a reflected pair lies wholly inside or wholly outside agree by inclusion-exclusion. Their mean is $1/4$, so the joint event costs at least $1/16$ by Jensen. Replacing the three noninitial points by the actual endpoints moves them by at most $3,2,4$ multiples of $\alpha$ modulo one. Conditional on $t_0,d_0$, $x$ is uniform. Thus success of the second offer is at least $1/16-18p$. Splitting at $p=1/576$ gives acceptance at least $1/1152$ per trial.

## Limits

Needs nonatomic measures and exact comparisons. The algorithm never needs the median set. Connectedness of the final pieces is lost. The many-person linear bound also requires the paper’s separate settlement and recursion estimates.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no direct use. A holonomy angle alone does not parametrize equally weighted cuts of interacting link configurations. Test the additive arc-excess identity before seeking an application.
