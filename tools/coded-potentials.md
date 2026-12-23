---
name: Kraft bounds with a random output potential
does: Convert local coding inequalities into a high-probability saving on a whole forest.
use_when: Intermediate bits are used once and fresh linear information appears at a known rate.
kind: concentration
field: Circuit complexity
status: proved
checked: Codex by hand for cancellation and in Lean 4.33.1 for all scaled local weight inequalities
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000143-beyond-five-n-gates/tex/full.tex#L55-L111 (Compressing the wires, saving lemma)
found: 2026-12-22
---

## Statement

PROVED in the saving lemma. Here is its sufficient-conditions form. Process a finite binary product forest in topological order. Each gate consumes two bits, each external or the possibly complemented output of a distinct child. Each child output is consumed once. Write $\pi=yz$, give the gate positive deterministic weights $w_0,w_1$ and put $w_t=w_0^{1-t}w_1^t$. The incoming weights $Y_y,Z_z$ are the corresponding child weights (undo complements) or $\kappa>0$ for an external input. Reveal both arguments. According to deterministic rank $r=0,1,2$, both are known beforehand, only $z$ is known and $y$ conditionally fair, or both are conditionally independent fair bits. Fresh arguments are external. Require respectively
$$\sum_{y,z}Y_yZ_z/(4w_{yz})\le1,\qquad
\sum_z\kappa\lambda Z_z/(2w_{z/2})\le1,\qquad
\kappa^2\lambda^2/w_{1/4}\le1$$
with $\lambda>0$. Charge a final output bit per root with $w_0+w_1=2$. For $W$ external inputs and $F=\sum r$, real Kraft lengths save at least $W\log_2\kappa+F\log_2\lambda-t$ bits over unit lengths, except with probability at most $\exp(-2t^2/\sum_{r>0}\log_2^2(w_1/w_0))$ for $t>0$ (zero if denominator zero).

## Why it works

CHECKED. Normalize the displayed masses, coding both bits successively for rank zero, just $z$ for rank one. Leave fresh bits at unit cost. Code a root by $w_\pi/2$. At each gate the log credit is at least $\log_2(\lambda^rY_yZ_z/w_{\mathbb E_{\rm past}\pi})$. Child factors cancel, leaving $(\pi-\mathbb E_{\rm past}\pi)\log_2(w_1/w_0)$ per gate. Apply conditional Hoeffding (CITED). For a rank-zero root with two external inputs and weights $(5/4,3/4)$ the first sum is $14\kappa^2/15$, allowing a strict gain.

CHECKED in [Lean](../work/anthropic/b07/LocalChecks.lean) with kernel output. Use $\kappa=1.035,\lambda=1.019$. The following pairs are in thousandths. An input from a child uses its pair in either order.

| Rank | Child inputs | Output to parent | Root |
|---|---|---|---|
| 0 | 0 | (1190,830) | (1250,750) |
| 0 | 1 | (1190,830) | (1200,800) |
| 0 | 2 | (1190,830) | (1150,850) |
| 1 | 1 | (1190,830) | (1250,750) |
| 1 or 2 | 0 | (1340,640) | (1300,700) |

I cleared denominators by hand. At rank one take integer $U=2w_0\,1000^2$ and $A=1035\cdot1019\,Z_0$ in the scaled notation. Require $A\le U$ before squaring to compare $(1035\cdot1019\,Z_1)^2w_0$ with $(U-A)^2w_1$. At rank two take fourth powers. The kernel checks the resulting 50, 10 and 2 comparisons by rank, including both positions of a lone child at rank zero.

## Limits

Conditioning is crucial. Shared children spend the same credit twice. This version includes every root output. The paper pays separately for missing outputs. I did not verify the bounds on individual lengths, the random cuts or the final gate constant.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Loops reuse variables and the conditional fair-bit assumption fails for Wilson plaquettes.
- Circuit lower bounds (2026-12-22) — ARGUED, open. Try multi-output potentials at reconvergent branches in the search for superlinear bounds on explicit Boolean functions.
