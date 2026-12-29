---
name: Projected bracket transport on a rational rectangle
does: Force a tensor with inputs in one summand and output in the other to vanish using two-point variations.
use_when: Moving rational curves generate sections at one point while fixing another, but the target bundle varies on the curve.
kind: rigidity
field: Holomorphic foliations
status: proved
checked: Codex checked tensoriality of the transport and the spanning argument at the diagonal endpoint.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Integrability-of-split-tangent-bundles-on-rationally-connected-manifolds-September-23-2026/main.pdf §§3–4 and Appendix B, using §2
found: 2026-12-26
---

## Statement

**PROVED.** Let $X$ be smooth connected projective over $\mathbb C$, $T_X=E_1\oplus E_2$ a holomorphic splitting into positive ranks. Suppose a holomorphic family of rational curves $g:\mathbb P^1\to X$ has submersive evaluation at two fixed distinct points $a,b$ into $X^2$ on a nonempty open parameter set. Both Frobenius tensors
\[
 \mathcal B_i:\bigwedge^2E_i\to E_j,\qquad (u,v)\mapsto P_j[u,v]\quad (j\ne i)
\]
vanish identically. The source supplies the family for rationally connected $X$. For a single curve with a [tangent rectangle](diagonal-box.md) $F$, one has $F^*E_i\simeq\mathrm{pr}_i^*g^*E_i$ by maps equal to the identity on the diagonal.

## Why it works

**CHECKED.** For $\xi\in E_j,e\in E_i$ the rule $\nabla^i_\xi e=P_i[\xi,e]$ is linear over functions in $\xi$ since $P_i\xi=0$, and obeys Leibniz in $e$. Along each fibre of $\mathrm{pr}_i$ it gives a holomorphic connection via $dF$. This uses no inverse at critical points. A holomorphic connection in one complex variable is flat. Simple connectedness of $\mathbb P^1$ and holomorphic dependence for linear ordinary differential equations give the transport starting on the diagonal.

Fix the $j$ coordinate at $b$. Now the input bundle is $g^*E_i$ while the output is the constant fibre $E_{j,g(b)}$. Feed the pulled-back tensor sections vanishing at $a$. Its value is a holomorphic vector-valued function on a compact curve, constant and zero. At $(b,b)$ transport is identity. Differentiating evaluation in directions with prescribed values $(0,w)$ and projecting gives all $w\in E_{i,g(b)}$. Hence the tensor vanishes there. The second evaluation has open image and holomorphic continuation finishes.

## Limits

**PROVED.** Appendix B covers parametrized rational curves by countably many smooth families, stratifies evaluation by rank, and uses coverage of general pairs to force full rank somewhere. I checked the deduction from submersivity, leaving the parameter-space argument as an input. **ARGUED.** The last test also kills any holomorphic multilinear tensor of positive arity with the same input and output types. On higher-genus fibres monodromy can spoil it.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. The flatness along the test curve and global generation of anchored variations have no identified analogues for Wilson holonomies.
