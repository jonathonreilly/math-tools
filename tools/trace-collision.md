---
name: Trace shattering from an injective color window
does: Non-shattering of one trace formula forces collisions of translated power cosets on a fixed finite subfield.
use_when: A power quotient may have infinite index but Frobenius acts trivially on its colors.
kind: logic
field: Model theory of fields
status: proved
checked: Fixed-field equivalence and trace-dual patterns by Codex (hand check)
source: https://hexagonmath.org/2612.05815v2 §3, Lemma 3.1, pp. 6–7
found: 2026-12-22
---

## Statement

PROVED as reported. In a field $L$ of characteristic $p>0$ let $q\ne p$ be prime and $\chi(x)=x(L^\times)^q$ with zero its own color. Suppose
$$\Phi(a,B,b;z)\ \Longleftrightarrow\ \exists u\ (u^p-u=az\ \land\ \chi(B-u)=\chi(b-u))$$
does not shatter a $j$-tuple of $z$ values, meaning that varying $(a,B,b)$ cannot realize all subsets of any such tuple. Let $\mathbb F_{p^m}=C\subset D=\mathbb F_{p^{pm}}\subseteq L$ with $m\ge j$, $p^m\equiv1\pmod q$. For every $b\notin D$ there are distinct $u,v\in D$ with $\chi(b-u)=\chi(b-v)$.

## Why it works

CHECKED. Suppose the translated colors are injective on $D$. Take $B=b^{p^m}$. For $u=w^{p^m}\in D$, $\chi(B-u)=\chi(b-w)$. Equality with $\chi(b-u)$ therefore tests exactly $u\in C$. Every root of $u^p-u\in C$ has $u^{p^m}-u\in\mathbb F_p$ and hence lies in $D$ after iterating $p$ times. For $a,z\in C$, the formula now tests zero absolute trace of $az$, since the image of the additive difference on $C$ is the trace kernel by dimension. A trace-dual basis for $j$ independent $z$'s realizes arbitrary zero and one patterns.

## Limits

One must have the finite subfields and the congruence simultaneously. NIP (absence of the independence property) supplies the shattering bound. I did not replay the claimed Lean project.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. The finite-field Frobenius step has no direct compact Lie group counterpart.
- Shelah's NIP field conjecture (2026-12-22) — PROVED use as reported in positive characteristic. This step does not address characteristic zero.
