---
name: Finite colour selection under ladder reflection
does: Finds a single colour that witnesses every reflected demand below a stronger condition.
use_when: An existing reflection property must survive a new colouring unknown to the elementary submodel.
kind: logic
field: Set theory
status: proved
checked: Codex reconstructed the obstruction for an arbitrary finite palette.
source: https://github.com/jrusakie/erdos-1176/blob/c2c87bbb45b11f3fe9b1222f989adfe6713e39c4/1176.pdf pp. 3–4, Lemmas 5–7, equation (3)
found: 2026-12-26
---

## Statement

**PROVED** for two colours. **CHECKED** The same argument gives this finite form. Let \(M\prec H_\Theta\) be countable with a poset \(P\) in \(M\), \(d=M\cap\omega_1\), \(L\subseteq d\). Write smaller for stronger. Suppose for every \(A\subseteq P\times\omega_1\) in \(M\), if \(A(r,d)\) for some \(r\le q\), then \(A(s,u)\) for some \(u\in L,\ s\in M\cap P,\ q\le s\). For any colouring \(c:L\to k\), \(0<k<\omega\), there exist \(q'\le q,\ i<k\) such that for **all** such \(A\) and \(r\le q'\) with \(A(r,d)\) there exist \(u\in L\) and \(s\in M\cap P\) with \(A(s,u)\), \(r\le s\) and \(c(u)=i\).

## Why it works

**CHECKED** Otherwise choose successively decreasing \(r_i\le q\) and a relation \(A_i\in M\) failing colour \(i\) at \(r_i\). The single relation saying that for each \(i\) some weaker \(s_i\) satisfies \(A_i(s_i,v)\) belongs to \(M\) by finiteness. It holds for the last condition at \(d\). Reflect to \(w\ge q\) in \(M\) at \(u\in L\) and choose the witnesses \(s_i\ge w\) in \(M\) by elementarity. For \(i=c(u)\) this contradicts failure at \(r_i\).

## Limits

The conclusion requires \(r\le s\), without requiring \(q\le s\) for arbitrary successful witnesses. No hereditary assumption on \(A\) is used. Countably many demands need not form an element of \(M\). I did not check all successor and limit fusion details.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. There is no forcing reflection property of the required form for finite-volume Gibbs laws.
