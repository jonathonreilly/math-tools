---
name: Hook deficits as additive charges under restriction
does: Control the total cost of restrictions across many levels by charging each root box only on eligible scales.
use_when: Branching generates many diagrams but their boxes outside a variable hook control the expensive terms.
kind: counting
field: Algebraic combinatorics
status: proved
checked: Derived the positive minimum-degree argument and summed the geometric scale cutoff (Codex, by hand)
source: OpenAI 238 [§4, hook deficits and §6, tree budget](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-strict-four-row-permanent-inequality-and-permutation-moments-September-26-2026/main.pdf)
found: 2026-12-22
---

## Statement

PROVED. For a partition $\lambda\vdash N$ write $k(\lambda)=N-\max(\lambda_1,\lambda'_1)$ and $t_h(\lambda)=\#\{(i,j)\in\lambda:\min(i,j)>h\}$ in one-based coordinates. Use zero for the empty diagram. If $\bigotimes_{i=1}^4 V_{\alpha_i}$ occurs under restriction to the Young subgroup of those sizes, then

$$
 \sum_i k(\alpha_i)\le k(\lambda),\qquad
 \sum_i t_h(\alpha_i)\le t_h(\lambda)\quad(h\ge1).
$$

CHECKED scale form. In any such restriction tree splitting into four equal sizes write $K=k(\lambda)>0$ for the root. Fix $0<a<1/2,\ H>2,\ M$ with $(M/4)^a\ge4^aH$. For any selection of nodes $\nu$ of sizes $m>M/4$, set $h_m=\lceil m^a\sqrt{K/N}\rceil$. Then
$$
 \sum_{\nu}t_{h_m}(\nu)
 \le\frac{\sum_{(i,j)\in\lambda}\log^+(\min(i,j)/H)+(K/2)\log(N/K)}
 {a\log4}.
$$

## Why it works

PROVED. Orient the parent on its longest side and use the first-row Littlewood–Richardson inequality. For the hook count give $h$ ordinary and $h$ transpose letters degree zero and an unlimited extra ordinary alphabet degree one. The CITED positive hook-Schur rule lets exactly a hook subdiagram use degree zero. Its largest possible size is $N-t_h$. Thus the minimum degree in the extra alphabet is $t_h$. Products add minimum degrees, and nonnegative coefficients preclude cancellation among occurring parents.

CHECKED. Apply the fixed-hook inequality separately at each level. A root box of depth $s=\min(i,j)$ can be charged only at $m<(s\sqrt{N/K})^{1/a}$. Sizes decrease by four and the lower threshold absorbs the rounding step. Only the $K$ boxes outside the longest side can be charged. Counting these levels gives the display.

## Limits

ARGUED. This only pays the leading term. The paper stops near a long row or column and separately bounds the number of active children, including stopped children charged at birth. I did not check every lower-order bound. Unlike this grading, a signed specialization can hide minimal terms by cancellation.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, no clear direct use. A gauge-theory analogue needs a nonnegative conserved lower grading of tensor channels. Already two spin-half factors can fuse to a singlet, defeating the direct additive spin charge.
