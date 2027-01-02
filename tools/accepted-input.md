---
name: Invert a full pass of noisy binary checks
does: Evaluate success and first-order ordering loss by reconstructing the unique accepted input per fault record.
use_when: Each coordinate is tested once and each successful operation shifts the whole binary label.
kind: counting
field: Graph state distillation
status: proved
checked: Codex rederived the indicator and the subset recurrence. No sequence search replayed.
source: https://arxiv.org/pdf/2612.35645v1 Appendix B (B1)–(B9), pp. 19–21, Appendix A (A14)–(A18)
found: 2026-12-26
---

## Statement

PROVED. On binary labels indexed by a finite set, sample an input with law $p$ and independently a record of pairs $(c_v,\delta_v)$ with bit $c_v$ and binary vector $\delta_v$. In order $\pi$ check each $v$ exactly once, requiring current bit $v=c_v$, then XOR the vector $\delta_v$. The unique accepted input has
$$s_v=c_v\oplus\bigoplus_{u\prec v}(\delta_u)_v.$$
Acceptance is $\mathbb E p(s)$ and accepted zero output has probability $\mathbb E[p(s)\mathbf1_{\{s=\bigoplus_u\delta_u\}}]$.

Assume $p(0)>0$ fixed. For a fault-free record all pairs vanish. Suppose a single fault at $v$ with pair $(c,1_D)$ has probability $\epsilon\lambda_{v,D,c}+O(\epsilon^2)$, multiple faults total $O(\epsilon^2)$. Given predecessors $S$, put $A=(D\setminus(S\cup\{v\}))\cup(\{v\}\text{ if }c=1\text{ else }\varnothing)$. The conditional probability of nonzero output is
$$\epsilon\sum_v \ell_v(S_v)+O(\epsilon^2),\qquad \ell_v(S)=\sum_{D,c}\lambda_{v,D,c}\mathbf1_{A\ne D}p(1_A)/p(0).$$

## Why it works

CHECKED. Undo earlier flips coordinate by coordinate. Bad accepted weight starts at zero so only the constant denominator matters. With ideal input each nonempty fault support and $c=0$ contributes exactly if $D\setminus\{v\}\subseteq S$. This is a cost on sets of precedences. The best first-order ordering therefore satisfies $J(\varnothing)=0$, $J(U)=\min_{v\in U}[J(U\setminus\{v\})+\ell_v(U\setminus\{v\})]$ by choosing the last test.

## Limits

ARGUED. The recurrence is exponential and only optimizes the linear coefficient. Current fidelity is insufficient for exact prefix merging. The paper's pair-based approximate update selects a maximum-entropy triple within the nonnegative interval of its last free cell. CHECKED limitation by uniform even versus odd parity on three bits. Pair laws coincide but conditioning on the third bit gives opposite pair parities.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. A Wilson sweep has continuous variables and no record forcing a unique initial label. Test the first repeated or unmeasured coordinate before using this inverse count.
