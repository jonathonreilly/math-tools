---
name: Separating current precision from observed irreversibility
does: Build a finite jump network where a variance bound beats the waiting-time entropy estimate by any factor.
use_when: One suspects that complete visible waiting-time statistics dominate a long-time precision bound.
kind: counterexample
field: Stochastic thermodynamics
status: proved
checked: CHECKED the killed-propagator symmetry and recovered the limiting ratio using renewal rewards. Did not reproduce the simultaneous scaling numerics.
source: https://arxiv.org/pdf/2612.39986 §§4.3–4.4, Fig. 2 and (26)–(37), pp. 9–11
found: 2026-12-26
---

## Statement

PROVED. For every $C>0$ there is a finite irreducible stationary jump chain with finite entropy production and a single visible bidirectional edge such that the large-time limit of $2(\mathbb E Q_T)^2/(T\mathrm{Var}Q_T)$ for its net count exceeds $C$ times the observed-transition entropy rate. The latter sums over consecutive visible signs $i,j$ the stationary event rate for $i$ times the integral of $\psi_{ij}(t)\log(\psi_{ij}(t)/\psi_{-j,-i}(t))$, where $\psi$ is the conditional time-and-next-sign density.

Take a ring of $2L$ states ($L\ge2$), forward rate $r$, backward rate $\epsilon r$, with antipodes $A,B$. Add visible $B\to A$ of rate $\kappa p$ and reverse of rate $\kappa q$, $p+q=1$, $b=\log(p/q)>0$. First take the long-time limit. At $\epsilon=0$ take $\kappa/r\to\infty$, then $L\to\infty$ with $L/r=\tau>0$. The estimator ratio tends to $\sinh(b)/b$. Choose $b$, then large finite $L$, then finite $\kappa$, then small **positive** $\epsilon$.

## Why it works

CHECKED. Eliminate the two identical hidden chains in the resolvent killed upon a visible event. Half-turn symmetry gives equal off-diagonal entries before adding the two different diagonal killing rates, and inversion preserves their equality. Thus same-sign waiting densities have constant ratio $p/q$ and opposite signs are self-reversed. The observed rate is $b$ times the mean current.

At zero backward rate the hidden departures from the antipodes start successive $L$-stage Erlang traversals, including the wait for departure. Fast visible mixing picks departure endpoint $A$ with probability $p$. Up to endpoint terms the visible count equals the signed number of traversals. In the fast limit signs are independent with mean $m=p-q$ and independent of durations (mixing before the rate-$r$ departure). Variance per time is $(1-m^2+m^2/L)/\tau$ by renewal rewards, mean rate $m/\tau$. Hence the limiting ratio $2m/[b(1-m^2)]$. At fixed finite parameters the simple stationary eigenvalue and count cumulants are continuous at zero backward rate.

## Limits

Zero backward rate itself gives infinite physical entropy production. The fixed simultaneous sequence on p. 11 is a numerical illustration. The ordered limits suffice.

## Tried on

- Yang–Mills (2026-12-26). No direct use seen. A directed hidden clock violates reversibility and cannot by itself refute a positive self-adjoint transfer estimate.
