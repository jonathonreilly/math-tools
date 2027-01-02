---
name: Infinite saturation with exact degree thresholds
does: Force a strict chain of single-element colons and identify the degree at which each new generator is needed.
use_when: Repeated division after evaluating two fractions creates new relations despite coherence at each finite stage.
kind: counterexample
field: Commutative algebra
status: proved
checked: CHECKED by hand the intermediate cancellation, dual-number tests and degree separation.
source: https://arxiv.org/pdf/2612.36799v1 §4 pp. 10–12 Propositions 4.1–4.2
found: 2026-12-29
---

## Statement

PROVED. Over any field $k$, form $B$ on $x,z,u_i\ (i\ge0),v_j\ (j\ge1)$ subject only to $xu_{i+1}=u_i^2+z^2v_{i+1}$. Localize at $(x,z,u_0,u_1,\ldots)$ to obtain $A$ with maximal ideal $\mathfrak m$. In $A[X,Y]$ set $P_0=Y$, $P_{i+1}=P_i^2+v_{i+1}X^2$, $f=xX-z$, $g_i=xP_i-u_i$, $J_n=(f,g_0,\ldots,g_n)$. The kernel $J$ of evaluation at $(z/x,u_0/x)$ in the fraction field satisfies
$$J_n=(J_0:x^n)\subsetneq J_{n+1},\quad J=\bigcup_nJ_n.$$
The classes of $f,g_0,g_1,\ldots$ freely generate $J/\mathfrak m J$ over $(A/\mathfrak m)[X,Y]$. Equations of total degree at most $d$ generate precisely $J_n$ when $2^{n-1}\le d<2^n$, $n\ge1$.

## Why it works

CHECKED. Modulo $J_n$ substitute $z=xX,u_i=xP_i$ through level $n$. The only new boundary equation is $xg_{n+1}=0$. Without it $x$ is regular since each finite tail is obtained backwards by monic quadratic adjunctions. This gives one colon step. Inverting $x$ gives the evaluation ideal. Send one $u_i$ or $z$ to a dual-number infinitesimal and all remaining maximal ideal generators to zero. Each map isolates a different coefficient modulo $\mathfrak m$.

PROVED. Replace $g_i$ by $u_{i-1}P_{i-1}+v_i zX-u_i$ modulo earlier equations. Conversely reduce squares of $u_i$ before substitution. For input $Y$-degree $<2^n$, substituted terms of degree at least $N=2^{n+1}$ require two substituted factors, hence $x^2$. Degrees remain below $2N$. Divide by monic $P_{n+1}$ and replace $x^2P_{n+1}$ by $xu_{n+1}$. Reduce tail squares again. Now each squarefree product in the remaining $u_i$ has coefficient of $Y$-degree below $N$. Under evaluation in independent coordinates $x,X,Y$ over $k(v_1,\ldots)$ their leading degrees lie in disjoint intervals by binary expansion.

## Limits

ARGUED. This is a special non-Noetherian construction. In particular fixed-degree testing misses the infinite saturation. No full check of the subsequent localization locus.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct use. The example cautions against extrapolating from bounded-degree identities without a finite-generation argument.
