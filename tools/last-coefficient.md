---
name: Doubling the last asymptotic coefficient to trap an infinite tail
does: Converts one finite enclosure and a formal series into rigorous upper and lower bounds on a connection constant.
use_when: A positive outgoing solution has an asymptotic recurrence with one-sided residual coefficients.
kind: bound
field: Nonlinear differential equations
status: proved
checked: Codex checked the residual recurrence, ordering and integrated errors. No numerical velocity signs or zero brackets replayed.
source: https://doi.org/10.5281/zenodo.25648818 §§1–2, equations (3)–(5), pp. 2–3
found: 2026-12-26
---

## Statement

**PROVED.** Suppose \(w>0\) solves \(4w\,dw/dX=1-w+3w^2/X\) from \(X_*>0\), and \(B'=-3(w-1)/(4X)\). Set \(q=1/X,\ q_*=1/X_*\), \(a_0=1\), \(a_j=(2j+1)\sum_{i=0}^{j-1}a_i a_{j-1-i}\). For \(d\ge1\) put \(P=\sum_0^d a_j q^j,\ Q=P+a_d q^d\) and \(R[S]=S-1-3qS^2-4q^2SS'\), with prime here in \(q\). If \(P(q_*)<w(X_*)<Q(q_*)\) and \(R[Q](q_*)>0\), the barriers persist for all later \(X\), and
\[
 B(X_*)-T(Q)\le B(\infty)\le B(X_*)-T(P),\qquad
 T(S)=\tfrac34\sum_{j=1}^d [q^j]S\,q_*^j/j.
\]

## Why it works

**CHECKED.** Write \(4SS'=2(S^2)'\) in the residual. The coefficient subtracted at \(j\) is \((2j+1)[q^{j-1}]S^2\). Thus \(R[P]\) has only nonpositive remaining terms. In \(R[Q]\) the first uncancelled term is \(+a_d q^d\) and all higher terms are nonpositive. Checking the upper sign at the largest \(q\) suffices. Since the residual is \(4S\) times the slope excess in \(X\), scalar comparison traps the solution on the positive branch and permits continuation. Integrating costs exactly \(3a_d q_*^d/(4d)\) in interval width.

## Limits

The source obtains these variables from \(r''=t^2/r^3\) by \(s=\log t,\ z=r/t,\ X=z^4,\ w=z^3 dz/ds,\ B=s-X/4+3\log z+1-w\). The branch must already be outgoing. A larger truncation order can spoil the upper residual test. Convergence of the formal expansion is unnecessary.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open as an ultraviolet test only.** Look for a scalar differential inequality for a controlled running coupling with sign-certified higher residuals. A free-sign irrelevant coupling of the same order kills the scalar comparison. Even a successful tail estimate would not cross the strong-interaction region.
