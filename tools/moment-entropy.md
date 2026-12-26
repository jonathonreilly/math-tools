---
name: Shannon entropy gap from a shared parity matrix
does: Bounds the entropy difference of two binary laws from the number of jointly testable parities.
use_when: Observations contain every pairwise union from some large family of subsets.
kind: bound
field: Information theory and statistical mechanics
status: proved
checked: Codex — checked the triangular orthogonalization, zero columns and the entropy tangent
source: https://hexagonmath.org/2612.08313v1 §2.5, pairwise unions lemma
found: 2026-12-26
---

## Statement

PROVED. For laws \(p,q\) on \(N\) signs let \(\mathcal F\) contain \(D\ge1\) distinct subsets. If the laws agree on the marginal on \(A\cup B\) for each \(A,B\in\mathcal F\), then
\[
 |H_2(p)-H_2(q)|\le N-\log_2 D
\]
in bits. CHECKED. Equality of the moments on \(A\triangle B\) suffices.

## Why it works

Write \(M=2^N,\ C=M/D\), and \(v_x\) for the parity vector at word \(x\), padded to dimension \(M\). The hypotheses equate its second moment matrices. Order words by decreasing \(q_x\). Choose orthonormal \(e_i\) successively so that the first \(x\) vectors span a space containing \(v_x\), filling a redundant step arbitrarily. Set \(K_{xi}=|\langle v_x,e_i\rangle|^2\).

CHECKED. Rows sum to \(D\), columns sum to at most \(M\) by parity orthogonality, and \(K_{xi}>0\) implies \(q_x\le q_i\). The column averages under \(p,q\) coincide, say \(m_i\). In nats put \(f(y)=-y\log y\). For \(r=q_i>0\) use the tangent at \(r/C\) for \(f(p_x)\) and \(f(q_x)\ge-q_x\log r\) on that column. Thus
\[
 \sum_x K_{xi}[f(p_x)-f(q_x)]\le Dq_i+m_i(\log C-1).
\]
If \(r=0\), \(m_i=0\) and there is no contribution. Sum, divide by \(D\), then reorder for the reverse bound.

## Limits

ARGUED. A fixed number of tests gives little saving in a large system. The tangent argument uses exact moment equality. I did not check the full mask asymptotics.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Use as a diagnostic for binary labels extracted from the boundary. A small absolute entropy loss would require \(D/2^N\) near one in this bound. The estimate alone gives no control over the unobserved continuous conditional law.
