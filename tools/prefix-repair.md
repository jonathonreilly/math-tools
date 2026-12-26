---
name: Prefix-preserving repair through a completion rectangle
does: Inject a defect fiber into a specified neighboring child and recover a uniform unpadded object at controlled cost.
use_when: Small coordinates are explicit and a complete rectangle of large coordinates is represented by its completion count.
kind: construction
field: Contingency tables
status: proved
checked: CHECKED by Codex for both coincident corners, the inverse with a hidden corner and the count used for unpadding
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Uniform-Sampling-of-Contingency-Tables-with-Arbitrary-Margins-September-24-2026/main.pdf §2, repair and prefix preservation, small entries and unpadding, §4, conditional repair
found: 2026-12-22
---

## Statement

PROVED · Take unrestricted nonnegative integer $m\times n$ tables with fixed nonnegative integral margins of equal total, $m,n\ge1$. Let $d=10+(m+1)(n+1),\ L=d^{12},\ U=d^{20}$. The large block consists of all intersections of rows and columns of margins at least $U$. On each other cell keep $x,q\in[0,U]\cap\mathbb Z$, the row and column versions of its value. Subtract $x$ from row margins and $q$ from column margins. Require nonnegative residuals, zero on lines missing the block. Complete the block with these residuals increased by $L$ per incident block cell. Give a state weight equal to its number of completions.

A transversal has $x=q$. A defect has $q=x-e_t+e_s,\ t\ne s$. In row-major order fix a balanced prefix before $s$ and $x_s=l-1,\ q_s=l$. For fixed $t>s$, all such defects with their completions inject into the transversal child at $s$ of value $l$ if $s,t$ share a row and $l-1$ otherwise. In particular $c_t\le\max(z_-,z_+)$ in [integer-hole-flow](integer-hole-flow.md), giving a coefficient at most $2+2d(U+1)^2$ after multiplying that inequality by $\min(z_-,z_+)$.

PROVED · A uniform joint state and completion over all transversals and defects is a transversal with all large entries at least $L$ with probability at least $1/[2(1+d^2)]$. Subtract $L$ there on success to get a uniform original table.

## Why it works

CHECKED · Write $s=(i,j),t=(i',j')$. Send one unit from $t$ to $v=(i',j)$ in the row version and set the column version equal to the result. If $v$ is hidden, increment the completion there and just decrement $x_t$ in the visible part. Row and column constraints agree. A visible receiver has an incident margin below $U$, ensuring capacity. The receiver can equal $s$ or $t$. In the latter case the row version stays fixed. For fixed $s,t$ undo those operations and reconstruct $q$. A later row cannot touch the prefix. The same injection without the prefix bounds total weight by $1+d^2$ times transversal weight.

PROVED · Compare transversals with **all** tables on the enlarged margins. For a marked block cell below $L$, choose a donor in its row and one in its column of size at least $U/(2d)$ each. Perform any integer switch of size $1,\ldots,\lfloor U/(2d)\rfloor$ from those donors to the marked and opposite cells. The output, donor locations and old marked value recover the move. Thus the bad fraction for that cell is at most $4Ld^3/U$. The union bound gives $4Ld^4/U<1/2$. Every passing enlarged table unpads uniquely and every original table pads to a passing one. Transversal count with completions is at most the enlarged count.

## Limits

CHECKED · The small-entry estimate is for the enlarged, unrestricted family. It need not hold in each residual fiber. Structural zeros, upper bounds at the receiver or a nonrectangular hidden block can invalidate the injection or the donor switch. I did not check all complexity estimates for sampling the hidden block.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct transfer. A plaquette flux repair must preserve every intermediate intertwiner constraint and the measure. Try one saturated vertex at the missing corner. The table proof has no such constraint.
- Counting degree-constrained bipartite graphs, ARGUED · Test the repair with a full opposite corner. The unit capacity can immediately block it.
