---
name: Angle bounds from disjoint braid centers
does: Constrain three-strand stable lengths using positivity on disjoint commuting blocks of a larger braid system.
use_when: Centralizer characters are available but a single rank-two relation leaves the angle free.
kind: rigidity
field: Geometric group theory
status: proved
checked: CHECKED by Codex by deriving the normalized recurrence and substituting the two Gram tests.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Artin-group-with-no-geometric-CAT-0-action-September-23-2026/paper.pdf — §§2–3, braid-angle proposition (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Artin-group-with-no-geometric-CAT-0-action-September-23-2026/build/sections/braids.tex#L10-L213)
found: 2026-12-26
---

## Statement

PROVED. A group acts properly and cocompactly by isometries on a nonempty proper CAT(0) space. Put $\ell(g)=\lim_n d(x,g^nx)/n$. Let $s_1,\ldots,s_{2k-1}$, $k\ge3$, satisfy $s_i s_{i+1}s_i=s_{i+1}s_i s_{i+1}$ and commute at distances at least two. No embedding of the braid group is needed. With $D=\ell(s_1^2)>0$,
$$
 3\left(\frac{\ell((s_1s_2)^3)}{3D}\right)^2
 \ge 1-\frac{3k-4}{(k-1)(k-2)} .
$$
At $k=20$ the squared ratio is at least $143/513>1/4$.

## Why it works

Use the §2 stable pairing on commuting pairs obtained by polarizing squared length. For fixed $g$ it is additive on its entire centralizer. Define $L_1=1$, $L_j=s_{j-1}L_{j-1}s_{j-1}$, $Z_r=L_1\cdots L_r$, $N_r=\binom r2$, $R_r=\ell(Z_r)^2/(N_r^2D^2)$. The braid relations give $Z_3=(s_1s_2)^3$ and centrality in the initial block. Pairing with $Z_r$ gives the same value for every block generator by the braid relation. Its word length is $2N_r$, so $\langle s_1^2,Z_r\rangle=N_rR_rD^2$.

All nonadjacent squared generators pair to $cD^2$ by the shift conjugation and the character of $s_1^2$. Keep $L_3$ intact in that character. Each later $L_j$ adds $j-3$ pairs of distant letters to it, giving
$$
 N_rR_r=1+(r-2)(3R_3-1)+\binom{r-2}2 c.
$$
CHECKED the $k$ commuting odd squares give $c\ge-1/(k-1)$ by the squared length of their product. Two disjoint $k$-strand centers pair to $N_k^2cD^2$ by expanding one character and then the other. The squared length of their quotient gives $R_k\ge c$. Substitute both into the recurrence using $N_k-\binom{k-2}2=2k-3$.

## Limits

Additivity across the centralizer matters. Expanding $L_3$ into individual letters against $s_1^2$ would use it outside its domain. The proof of the ambient character theorem and the construction of the 116-generator group were not independently audited.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no use. In a compact group with its usual metric every stable length is zero.
- Geometric CAT(0) actions of classical braid groups (2026-12-26). ARGUED a test for proposed metrics on many strands. Check this ratio first. The bound alone gives no construction or obstruction for the braid group itself.
