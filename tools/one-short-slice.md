---
name: Slicing a shifted lattice with one short dual direction
does: Reduces failure to meet a cube to a coordinate obstruction outside a quadratic exceptional set.
use_when: One small dual vector prevents full transference but the second minimum is large.
kind: counting
field: Geometry of numbers
status: conditional
checked: CHECKED by Codex by hand for projected minima, boundary slices and Smith factors. Transference is an input.
source: https://doi.org/10.5281/zenodo.25643980 §11 Lemma 26 pp. 17–18 and Proposition 27 pp. 18–19
found: 2026-12-28
---

## Statement

**PROVED given CITED transference** $\mu(\Lambda)\lambda_1(\Lambda^*)\le r/2$ in rank $r$ with Euclidean covering radius $\mu$. Let $j\ge5$, $a,f\ge1$ be integers, $x\in\mathbb Z^f$, $S\subset\mathbb Z/j$ contain a unit. Put
$$\Gamma=\mathbb Z^f+\mathbb Zx/a,\quad h=1/2-1/j,\quad \eta=(j-4)/(2j),\quad K_0=f/(2h),\quad K_1=(f-1)\sqrt f K_0/(\sqrt3\eta).$$
Let $\lambda_i$ be the Euclidean successive minima of $\Gamma^*=\{m\in\mathbb Z^f:m\cdot x=0\bmod a\}$, with $\lambda_2=\infty$ in dimension one. If $\lambda_2>K_1$, every translate $cx/(ja)+\Gamma$, $c\in S$, misses $[1/j,1-1/j]^f$ if and only if $ja\mid x_\ell$ for some coordinate. For uniform $x\bmod ja$, the probability of missing with all translates exceeds or equals $1-(1-1/(ja))^f$ and the excess is at most $(2K_1+1)^{2f}K_1^2/a^2$.

**PROVED application.** For a primitive list $u$ of $j-1$ distinct positive speeds whose maximum simultaneous distance from integers is $1/j$ and whose maximizing times modulo one are exactly $S/j$, this miss is equivalent to a strict drop below $1/j$ for $(au,x)$. Indeed only times $(c/j+k)/a$ can work.

## Why it works

**PROVED.** Divisibility freezes one coordinate at zero. If $\lambda_1>K_0$, a ball about the cube center suffices. Otherwise choose a shortest dual vector $m$. It is primitive in the dual, so its levels on the translate are one unit apart. The dual of the lattice in a level is the projected dual (extend $m$ to a dual basis). Subtract a nearest multiple of $m$ from any independent vector. Its length is still at least $\lambda_2$ and its axial component at most $\lambda_1/2$, so the projection has length at least $\sqrt3\lambda_2/2$. Slice covering costs at most $(f-1)/(\sqrt3\lambda_2)$, zero for a point.

If $\|m\|_1\ge2$, the cube projects to length at least $4h=1+2\eta$. Choose a level with slack $\eta$ at each end. Move the center in the coordinate signs of $m$ to that level. The point retains sup-norm slack $\eta/\|m\|_1\ge\eta/(\sqrt f K_0)$, enough for covering. If $m=\pm e_\ell$, $a\mid x_\ell$. Choose a unit $c$ to put the frozen coordinate in the closed target interval unless $ja\mid x_\ell$, and cover the center in the remaining coordinates.

**CHECKED.** For two independent short rows the product of Smith factors is the gcd of maximal minors, at most $K_1^2$. Their common congruence has probability at most this product divided by $a^2$. Sum over ordered pairs. No assumption of a prime modulus is needed.

## Limits

**CHECKED.** Primitivity in the dual allows $m=ge_i$ for $g>1$. Treat it in the wide projection case. At $j=4$ the slack vanishes. The bound on the exceptional set can exceed one. Replacing $r/2$ by $r^{3/2}/2$ in the input multiplies the original $K_0,K_1$ by $\sqrt f,\sqrt{f(f-1)}$ respectively for $f>1$.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED.** No direct use. A uniform residue law and a second minimum estimate would both have to be supplied for the relevant modes.
- Lonely runner conjecture (2026-12-28). **ARGUED, open.** On a known extremal list, test the maximizing times for the unit and denominator conditions before counting deficient extensions.
