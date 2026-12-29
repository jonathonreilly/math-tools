---
name: Strict reflection from stacks of root counts
does: Factor a circular word count as a Gram matrix with a private leading coordinate for each word of maximal length.
use_when: A recursive class has opposite first and last decompositions and equality in a reflection bound matters.
kind: counting
field: Boolean combinatorics
status: proved
checked: Codex checked the adjoint by hand and corrected the PDF derivative using the deposited source. No kernel replay of that file.
source: https://doi.org/10.5281/zenodo.25655820 §3 pp. 4–5, §4.1 and accompanying whole.lean lines 523–570, 606–608, 673–726
found: 2026-12-26
---

## Statement

PROVED with the correction below. For binary words use convolution over all ordered splits, unit $1$ supported at the empty word and letter indicators $[i]$. Set $F=1+R_0+R_1$, $X_i=1+R_i$, $R_i=F*[i]*X_{\bar i}=X_{\bar i}*[i]*F$. These count ordered full binary trees with the given inorder internal labels, root $i$ and no same-labelled right child, with the second decomposition obtained by reversing the associativity convention. Let $H=\sum_i[i]*X_{\bar i}=\sum_i X_{\bar i}*[i]$ and $v^*$ reverse and complement $v$.

Set $q_\emptyset=1,\ q_{is}=q_s*R_i,\ V_u(s)=q_s(u)$. For nonempty $u,v$,
$$H(uv^*)=\sum_s V_u(s)V_v(s),\qquad H(uv)^2\le H(uu^*)H(v^*v),$$
with equality in the inequality exactly when $u=v^*$. In particular every even-length circular maximum alternates.

## Why it works

CHECKED. For $d_af(w)=f(wa)$, splitting the last convolution gives
$$d_aR_i=R_i*X_{\bar a}+\mathbf1_{a=i} X_{\bar i}.$$
The PDF p. 5 prints $F$ in the last term. That would give $R_0(00)=2$ instead of one. The attached source uses $X_{\bar i}$. Index the stack by its **last** block first, as in the source, without a further reversal. Then
$$V_{ua}(is)=V_u(is)+V_u(\bar a\,i s)+\mathbf1_{i=a}(V_u(s)+V_u(\bar a s)).$$
Summing against $V_v(is)$ shows that appending $a$ is adjoint to appending $\bar a$ on nonempty inputs. The empty coordinate vanishes there. Peel $v$ to a singleton where the pairing is $R_i(u)$. Nonempty blocks force support in degrees at most $|u|$ with only the reversed word at top degree, coefficient one. Distinct vectors cannot be proportional. A cyclic defect placed at an equal-halves cut forces strict improvement of one reflected half.

## Limits

Both decompositions matter. Without a private leading coordinate only weak reflection follows. I did not replay semantic uniqueness or the odd-length comparison, which requires bounds for the second-best even shapes.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no present application. A private spin-network coefficient could force strictness, but its squared size relative to the full norm must stay positive under refinement. A coefficient tending to zero kills that inference. Strict positivity alone also holds in abelian examples.
