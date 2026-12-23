---
name: Artin–Schreier interpolation on additive quotients
does: A nonzero quotient class realizes arbitrary binary patterns and forces locality under non-shattering.
use_when: A Frobenius-stable additive subgroup has many field scalars.
kind: logic
field: Positive-characteristic model theory
status: proved
checked: Induction identity and principal ideal argument by Codex (hand check)
source: https://hexagonmath.org/2612.05815v2 Appendix A, Lemma A.1 and Proposition A.2, pp. 13–14
found: 2026-12-22
---

## Statement

PROVED. Let $K$ be a field of characteristic $p>0$, $F\subseteq K$ a subfield, $J$ an $F$-linear subspace stable under Frobenius, $\wp(u)=u^p-u$. For $m\in\mathbb N$ and finite $S\subseteq F$ with $|S|>p^m$ there exist $a_1,\dots,a_m\in S$ such that every $v\in J^m$ admits one $x\in J$ satisfying $a_i^{p^m}x-v_i\in\wp(J)$ for all $i$.

Consequently a unital subring $R\subset K$ containing subfields of arbitrarily large cardinality is local if, for every $d\in R$, the tests $x\mapsto[tx\in\wp(dR)]$ for $x,t\in K$ have finite non-shattering length, meaning that for some $m$ no $m$ choices of $t$ give all binary patterns as $x$ varies.

## Why it works

CHECKED. To pass from $m$ to $m+1$ choose $b\in S$ nonzero and apply induction to the image of $w\mapsto\wp(w/b)$, whose fibres have size at most $p$. Use $b$ and the chosen preimages $w_j$ as scalars, $z_j=w_j/b$. Interpolate $v_j-z_jv_0$ by $u$. Put $x=b^{-p^{m+1}}(v_0^{p^{m+1}}+u-u^p)$. Modulo the additive subgroup $\wp(J)$,
$$z^{p^{m+1}}(v_0^{p^{m+1}}+u-u^p)
\equiv zv_0+(z^p-z)^{p^m}u,$$
by telescoping Frobenius differences. This includes $z=1$.

Apply to $J=dR$. Any missing class together with zero shatters every prescribed length, so $\wp(dR)=dR$. For $a\in R$, set $d=a(1-a)$ and solve $\wp(du)=\wp(a)$ since $\wp(a)\in dR$. Then $a-du\in\mathbb F_p$. If nonzero it is a unit divisible by $a$. Otherwise $a=0$ or $(1-a)u=1$.

## Limits

Only additive quotient operations are licensed. $\wp(J)$ need not be an $F$-subspace. I did not replay the reported formalization.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen in characteristic zero.
- Shelah's NIP field conjecture (2026-12-22) — PROVED use as reported. Apply locality also to finite integral subalgebras in finite extensions. A lift of a simple residue root there is unique in its residue class, hence fixed by the splitting-field automorphisms and descends by separability.
