---
name: Two independent scalings for a nonvanishing orbit
does: Certify arbitrarily long nonzero iterates by a four-step rational return on a quotient.
use_when: Direct iteration doubles degree but a few observables close with different homogeneous weights.
kind: counterexample
field: Polynomial dynamics
status: proved
checked: CHECKED the induced quadratic response, scaling relation and all four transitions in Lean 4.33.1. Hand-checked nonvanishing by induction.
source: https://arxiv.org/pdf/2612.39823v1 §6 (6.1), Lemma 6.1 and Theorem 6.2
found: 2026-12-26
---

## Statement

PROVED. In characteristic zero take $y=(a,b,c)$ and two pairs $X_i=((u_i,h_i),(v_i,k_i))$ with plane vectors $u_i,v_i$ and scalar heights. Set $Q_i=h_i v_i-k_i u_i$, $(Q_1,Q_2)=((U,V),(W,Z))=q$. Send $y$ to $(U,V+W,Z)$ and each member $(u,h)$ of $X_i$ to $(hp_i,\det(u,p_i))$ with $p_1=(b,c),\ p_2=(-a,b)$. Starting with $y=(-1,1,1)$ and $q=(0,1,2,0)$, every iterate is nonzero. Realize either prescribed $Q_i$ by $((0,1),(Q_i,0))$.

## Why it works

The new pair observable is $\det(p_i,Q_i)p_i$. Thus $q'=(bD,cD,-aG,bG)$ with $D=bV-cU$, $G=-aZ-bW$. Scaling $(y,q)$ by $(x,z)$ scales its image by $(z,x^2z)$. Divide these blocks separately. Starting at $((-r,1,r),(0,1,s,0))$, the successive representatives are

1. $((0,1,0),(1,r,-rs,-s))$
2. $((1,r(1-s),-s),(1,0,0,s))$
3. $((1,0,s),(r(1-s),-s,1,-r(1-s)))$
4. $((r,1,-r),(0,1,s^{-2},0))$.

CHECKED. [Lean](../work/2026-12-25/b01/Engel.lean) verifies the polynomial steps with the cleared factors, log. Those factors are nonzero if $rs(1-s^2)\ne0$. At return $j$ we have $r=(-1)^j$, $s=2^{(-2)^j}$, so the condition persists by the embedding of the rationals.

## Limits

The initial exclusion alone need not persist for arbitrary $s$ (try a fourth root of unity). The induction and field interpretation are hand arguments. This orbit need not be periodic before dividing out scales.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. No direct use for the gap. A quotient that discards a separate normalization on each torus can discard the entire free-energy difference.
- Jacobian conjecture (2026-12-26) — ARGUED test of termination arguments. The associated invertible perturbation in nilpotent-pencil has nilpotent Jacobian for its quadratic term but the term itself never iterates to the zero map.
