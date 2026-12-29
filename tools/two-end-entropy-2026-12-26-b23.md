---
name: Exchangeable end blocks and two entropy readings
does: Control the enumeration error and marginal relative entropies by exposing the same decomposition in two orders.
use_when: A final completion count fluctuates strongly and its second moment is tractable only on small blocks.
kind: counting
field: Design enumeration
status: proved
checked: CHECKED by Codex by weighted counting, variational entropy and adding the two inequalities.
source: https://doi.org/10.5281/zenodo.25650718 §11.2, (11.2)–(11.4), p. 23 · https://doi.org/10.5281/zenodo.25650699 §12.2, pp. 24–25 · https://doi.org/10.5281/zenodo.25650598 §18 · https://doi.org/10.5281/zenodo.25650704 §3, Thm 3.2 and §9.4 · https://doi.org/10.5281/zenodo.25650707 §6.3
found: 2026-12-26
---

## Statement

**CITED** earlier library form ([source](https://hexagonmath.org/2612.08276v1), §2, Thms 2.1–2.2). **CHECKED** directly. For a random legal labeled partition $M$ of a fixed finite set into $R$ pieces, independently order labels uniformly. For $1\le s\le R/2$ let $I$ be the first $s$ labels, $c_I(U)$ the number of legal ordered blocks with union $U$, and $N_t$ a conditional support bound at step $t$. Then
$$
H(M)\le \mathbb E_\pi\log\sum_U c_I(U)^2+\sum_{t=s+1}^{R-s}\mathbb E\log N_t.
$$
Use natural logs. Give each first block weight $c_I(U)$. The entropy cost subtracts $\mathbb E\log c_I(U)$, exactly cancelling the last block's bound after averaging the order. The exposed union determines the last resource set.

**PROVED** extension in the dense-host paper, §11.2. Here is a **CHECKED** finite version of the step. Let $U$ now denote the uniform law of ordered decompositions into $g\ge3b$ exchangeable pieces. Put $v=\log(\#\text{decompositions}/R_*)$, $R_*>0$. Let $D$ be the maximum relative entropy of a $j$-piece union against its reference law ($b\le j\le g-b$), $T$ that of the ordered first $2b$ pieces against their reference. For a positive-on-realizations normalized $b$-block completion count $f$ write $L=\mathbb E_U\log f$. Suppose

- the single-union reference satisfies $\log\mathbb E f^2\le a$ and the ordered reference satisfies $\log\mathbb E f_1 f_2\le c$ on its two consecutive blocks,
- revealing a maximizing union and finishing its two sides gives $v+D\le2L+r$, while revealing the ordered prefix and finishing the remainder gives $v+T\le L+s$.

Then
$$
2v+D/2\le c+a/2+r+s.
$$
In particular $v\ge-\delta$ implies $D\le 2c+a+2r+2s+4\delta$.

## Why it works

**CHECKED.** By the entropy inequality applied to $2\log f$ and $\log(f_1 f_2)$ we have $2L\le D+a$ and $2L\le T+c$. Use the latter in the first reading and the former in the second. The prefix divergence cancels. For example, for $j$-regular unions use uniform $j$-factors as reference, and for the ordered prefix use uniform disjoint matching lists. Reveal the union first to subtract its divergence from log support. Each side is then exposed by individual matching choices until $b$ are left. For a normalized step count $X_j$ at marginal divergence $D_j$,
$$
\mathbb E_U\log X_j\le (D_j+\log\mathbb E_{\rm ref}X_j^{p_j})/p_j .
$$
**PROVED** in the bounded-demand paper, Thm 3.2, powers $p_j=j^{1+\epsilon}$ are affordable there. Summing over distinct degrees $j\ge b$ makes the coefficient on $D$ vanish as $b\to\infty$. This lets one absorb errors of size $o(1)(1+D)$.

## Limits

The two readings require the same main term. The mixed reference moment is a separate estimate. A lower bound for $v$ is required to deduce small divergence. The source papers establish their own enumeration inputs. I have not replayed the Gaussian integrals, concentration or claimed formalizations.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open only after an exact change of variables. Test disjoint translates of a seam with the common bulk divided out. Reject if the two seam log moments have a residual area term or if the final cut is not determined by the revealed pieces. Arbitrary time order is not exchangeable.
- Counting resolutions of higher Steiner systems (2026-12-26) · ARGUED, untested. Count simultaneous completions on two disjoint blocks first.
