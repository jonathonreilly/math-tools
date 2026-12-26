---
name: Amplifying bounded contact by summing jet ranks
does: Force a germ inclusion when restriction loses one order of dimension growth.
use_when: A mean vanishing bound survives changes of branch but the missed germ may vary with the test.
kind: rigidity
field: Transcendence theory
status: proved
checked: Codex checked the truncated series count, order of choices and filtration sum.
source: "[Uniform contact](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Schanuels-conjecture-December-11-2026/build/main.tex#L1268-L1336) · [Intersection jets](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Schanuels-conjecture-December-11-2026/build/main.tex#L1400-L1434) · [Subgroup inclusion](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Schanuels-conjecture-December-11-2026/build/main.tex#L1728-L1757) · [Uniform contact on varying planes](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-p-adic-Schanuel-conjecture-December-11-2026/build/main.tex#L1893-L1962)"
found: 2026-12-26
---

## Statement

PROVED reduction. Let spaces $V_d$ of dimension $N_d\ge c d^h$ ($c>0$, integer $h\ge1$) carry decreasing order filtrations $F^j$ with $F^0=V_d$. Suppose for each fixed positive integer $L$ and arbitrarily large $d$ the same data satisfy
$$N_d^{-1}\sum_{j=1}^{Ld}\dim F^j\le Cd$$
with $C$ independent of $L,d$. If a failed inclusion forces $\operatorname{codim}F^j\le C_L j^{h-1}$ for $1\le j\le Ld$, it is impossible. For a varying hypersurface equation on an $h$-plane, nonzero of order $e\le D_0$, the dimension available for jets below $j$ modulo the equation is exactly
$$\binom{j+h-1}{h}-\binom{j-e+h-1}{h}\le D_0\binom{j+h-2}{h-1},$$
taking the second term zero for $j\le e$.

## Why it works

CHECKED. Multiplication by the equation increases the order of a nonzero formal series by precisely $e$. Subtract the free multipliers below $j-e$. A jet restriction factoring through this quotient has the asserted rank loss. Summing gives mean at least $Ld-C_L L^h/c$. Fix $L>C$ first. Then choose $d$ and only then a branch meeting both bounds.

PROVED uniformity device. If the coefficients of restriction to a line are regular in parameters on a Noetherian affine chart, the ideal of all coefficients is generated through some finite order. Excluding contained lines on the allowed parameters gives the same contact bound on every plane containing such a line. Projecting finite conditions gives constructibility even if the planes vary.

## Limits

The filtration must really be the kernel of jets on the intersection. The complex paper allows corrections by Taylor multiples of subgroup equations before projecting. I did not verify the adelic mean upper bounds or simultaneous realizations. Parameter dimension alone does not supply a jet rank bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for dimension counting alone. One parameter at $d$ distinct points can have rank $d$ under polynomial evaluation. A uniform order and a stable norm bound would both be needed.
- Schanuel-type problems (2026-12-26) · CITED application in both local settings. First exclude lines contained in the germ.
