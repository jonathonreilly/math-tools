---
name: Diagonalization with a witness table
does: Exclude a uniform countable menu of covers when the dual projective class has separation.
use_when: One can name candidate sets uniformly but has no definable rule to choose their indices.
kind: logic
field: Descriptive set theory
status: proved
checked: CHECKED the pointclass and diagonal argument by hand. No consistency proof audited.
source: https://hexagonmath.org/2612.09462v1 Prop 2.2 and (3), p. 7
found: 2026-12-29
---

## Statement

PROVED. Work in ZFC on \(2^\omega\), \(n\ge1\). Let \(p\) be a standard universal code for a pair \(A_0^p,A_1^p\) of boldface \(\Sigma^1_n\) sets. Suppose \(V_k(p,x)\) is uniformly \(\Sigma^1_n\), \(k\in\mathbb N\), allowing a fixed real parameter. Whenever the pair is disjoint, assume two indices \(k_i\) have sections covering the space together with \(V_{k_i}(p,\cdot)\cap A_{1-i}^p=\varnothing\) for \(i=0,1\). Then some disjoint pair of \(\Pi^1_n\) sets has no \(\Delta^1_n\) separator.

## Why it works

CHECKED. Present each nonempty intersection \(V_k(p,\cdot)\cap A_{1-i}^p\) as \(\exists w\,W_i(p,k,w)\) with \(W_i\) in \(\Pi^1_{n-1}\) (arithmetic for \(n=1\)). Code \(p\) and a table \(z_{ik}\) of reals into the tested real \(x\). Put \(x\in Q_i\) if the coded pair is disjoint and for every \(k\), \(V_k(p,x)\Rightarrow W_i(p,k,z_{ik})\). This is \(\Pi^1_n\) since the witnesses are read, never quantified over. The covering indices force disjointness of the two \(Q_i\). If \(C\) contains \(Q_0\) and misses \(Q_1\), code \((C,C^c)\), fill every possible witness cell first, then form \(x\). Membership in \(C\) forces \(Q_1\), nonmembership forces \(Q_0\).

## Limits

The countable table must fit into the input. The method does not absorb arbitrarily many new real parameters. No definable choice of the covering indices is needed.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no use seen. The pressure estimate has no descriptive-complexity restriction on its witnesses.
