---
name: Closing a variable shift with terminal readouts
does: Turn blockwise frozen inverses into a global bi-Lipschitz bijection by balancing each finite row with its last scalar.
use_when: A finite truncation loses one scalar and the coefficients are slowly varying only after multiplication by a local radius.
kind: construction
field: Nonlinear Banach geometry
status: proved
checked: Codex checked the larger-radius choice, error 24η, Brouwer regularization and the one possible outgoing block.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bi-Lipschitz-Absorption-of-c0-Without-a-Linear-Copy-of-c0-September-26-2026/paper.pdf §§3–4, weights, distance bounds and terminal scalars
found: 2026-12-26
---

## Statement

PROVED. Let U be the real $c_0$-sum of nonempty finite sup-norm coordinate blocks $U_{in}$, $i,n\ge1$, and $D=c_0\oplus_\infty U$. For $x=(t,z)$ put $r_{in}(x)=\max(\|z_{in}\|,\|z_{i,n-1}\|)$, using $z_{i0}=t_i$. On the closed unit ball of D take continuous block vectors and rows $v_{in},w_{in}$ with $\|v\|\le1,\|w\|_1\le2,wv=1$ and at each block
$$
 \min(r(s),r(s'))\max(\|v(s)-v(s')\|,\|w(s)-w(s')\|_1)
 \le\eta\|s-s'\|.
$$
Use $\eta=10^{-3}$ as in the paper, or any $0\le\eta<1/120$ in the estimate. For $s=x/\|x\|$ set $a_{i0}=t_i,\ a_{in}=w_{in}(s)z_{in}$. Then
$$
 g(x)_{in}=z_{in}+v_{in}(s)(a_{i,n-1}-a_{in}),\qquad g(0)=0
$$
is onto U with distance bounds $1/5-24\eta,5+24\eta$.

## Why it works

CHECKED. With weights frozen independently at each block, applying the row to the output reads the previous scalar. Recover $t_i=b_{i1},\ z_{in}=y_{in}-v_{in}(b_{in}-b_{i,n+1})$ for $b_{in}=w_{in}y_{in}$. Both norms are ≤ 5 and the null tails persist. Compare two inputs by freezing each pair at the **larger normalized** local radius, so any changed pair gets the smaller-radius estimate. Normalization costs $2\|x-x'\|/\max(\|x\|,\|x'\|)$. Per endpoint the vector costs $8\eta\|x-x'\|$, its own and the preceding row each $2\eta\|x-x'\|$.

Truncate to an N-square with N input scalars and append N outputs $a_{iN}$. For target $(y,0)$ with $h=\|y\|>0$, use the frozen inverse with state $x/\max(\|x\|,h/6)$ on the closed ball of radius $5h$. CITED. Brouwer gives a fixed point. Since $\|x\|\ge h/5$, normalization is exact. The zero terminal readouts kill all outputs at column $N+1$. The image contains every finite target and is closed by the lower bound.

## Limits

PROVED. To obtain localized weights, take normalized grid tents as rows and wider plateaux equal to one on their supports as vectors. Rotate consecutive bands with the same sine and cosine on both sides, preserving $wv=1$. Slow logarithmic rotations at radii below the reciprocal grid Lipschitz cost give the weighted bound. I checked the shift given the weights, not the entire grid implementation. Uniform invertibility with frozen parameters alone does not justify the moving inverse.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No direct use. On a periodic chain there is no free last readout to set to zero. Imposing it would change the trace boundary condition.
