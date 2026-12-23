---
name: Weighted cube boundary by an agreement determinant
does: Turn opposing cheap-flip conditions at a point and its antipode into a weighted edge-boundary inequality.
use_when: Local directions vary with the point and a direct injection from the interior to boundary edges is missing.
kind: local-to-global
field: Boolean isoperimetry
status: proved
checked: CHECKED by Codex by factoring the columns and comparing lowest weighted homogeneous parts, including zero costs.
source: [140 · weighted determinant lemma](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000140-aaronson-ambainis-proof/tex/determinant.tex#L1-L25)
found: 2026-12-22
---

## Statement

**PROVED.** Let $A\subseteq\{0,1\}^m$, $a_i\ge0$, $a(S)=\sum_{i\in S}a_i$, $s^S$ denote flipping $S$, and $\bar s$ flipping all coordinates. At each $s\in A$ choose $Q_s\subseteq[m]$ and $\kappa_s\ge0$. For **every** $S$ with $a(S)<\kappa_s$ require
$$
S\subseteq Q_s\Rightarrow s^S\in A,\qquad
S\cap Q_s=\varnothing\Rightarrow\bar s^{\,S}\notin A .
$$
Then
$$
\sum_{s\in A}\kappa_s\le\sum_i a_i|\{s\in A:s^{\{i\}}\notin A\}|.
$$
Only outgoing edges are counted. Costs may vanish.

## Why it works

**CHECKED.** Put $t^S=\prod_{i\in S}t_i$ and $K(u,s)=t^{R(u,s)}$, where $R$ is the set of agreements and $u,s\in A$. The diagonal product alone has full total degree, so $\det K\ne0$. For coordinate $i$ pair columns differing just there. Replace each pair by its sum and difference to extract $1+t_i$ and $1-t_i$. If $e_i$ counts outgoing edges, $(1-t_i^2)^{(|A|-e_i)/2}$ divides the determinant. Do this separately for each $i$ in the original matrix. Coprimality permits multiplying the divisors. The remaining polynomial has degree at most $e_i$ in variable $i$.

The least monomial weight $\sum a_i\nu_i$ of a product adds because the lowest-weight parts multiply in an integral domain. Removed factors have order zero, so the determinant has order at most $\sum a_i e_i$. To bound it below replace column $s$ simultaneously by
$$
\sum_{S\subseteq Q_s,\ s^S\in A}(-1)^{|S|}t^S K(\cdot,s^S).
$$
The change matrix equals identity at zero, preserving order. Omitted terms already have weight at least $\kappa_s$. In the completed sum each $i\in Q_s\cap R$ gives $t_i-t_i$. If there is no such $i$, the entry is $t^R\prod_{i\in Q_s}(1-t_i^2)$. Since $u=\bar s^{\,R}\in A$, the antipodal condition forces $a(R)\ge\kappa_s$. Every determinant term therefore costs at least $\sum_s\kappa_s$.

## Limits

The empty flip forces $\bar s\notin A$ when $\kappa_s>0$. Cheap singletons do not substitute for all cheap subsets. Costs must be common across columns. This is an inequality for a counting measure on a cube. Product-law applications introduce separate independent replicas. The source credits parallel results to Turturean. I did not replay its Lean development.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** At two independent draws of a conditionally independent link class, choose each link from one replica or the other. Let $A$ mark a high value of a slab observable. Test the antipodal implication first. Swapping arbitrary adjacent links across two interacting replicas changes their joint law. The conditional version in [fractional concentration](fractional-concentration.md) avoids that problem within one color only.
- **ARGUED · Kahn–Kalai type threshold problems.** A candidate use is a quantitative threshold estimate for a specific monotone family with cheaply completable witnesses on both sides. Merely knowing that a family is monotone does not give the antipodal implication.
