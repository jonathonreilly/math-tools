---
name: Uniform centering by increasing the number of orthant directions
does: Turn loss of balance in convex fibers into an additional nonnegative direction after rescaling a thin slice.
use_when: Convex limits may be nonsmooth and their fibers are normalized about a prescribed point that cannot be translated.
kind: rigidity
field: Convex geometry
status: proved
checked: Codex checked the exact-fiber convergence, thin-slice cap bound and full dimension of the new model.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-affine-Bernstein-theorem-in-dimensions-three-through-nine-September-24-2026/main.pdf §2, uniform centering at maximal direction number
found: 2026-12-22
---

## Statement

**PROVED** for the affine limit family of the paper. **CHECKED** with its closure properties as hypotheses. Let a family of closed full-dimensional convex sets in $\mathbb R^N$ be invariant under invertible affine maps and closed under local limits that are full-dimensional (local uniform convergence of distance functions). A $k$-model in coordinates $(s,y)$ is contained in $s_i\ge0$, contains every $(s,0)$ with $s_i\ge0$, and has compact caps $\sum s_i\le T$ for all finite $T$. Let $1\le k<N$ be maximal among models in the family. Then for one finite $C$ common to every such model and every positive $s$, its fiber $K_s$ satisfies $-K_s\subset CK_s$. In particular zero is interior.

## Why it works

**CHECKED.** Closedness and convexity with the orthant imply one can add any nonnegative $s$-direction, by interpolating with points far along the ray. Contraction toward zero and this monotonicity compare fibers. In particular full dimension implies every positive fiber has interior.

Normalize failing fibers to $s=\mathbf1$ and apply a linear John normalization in $y$ retaining zero. In dimension $m=N-k$ the result contains a unit ball centered within distance $m$ of zero and lies in $B_{2m}$ with closure allowed (CITED John theorem). Monotonicity and contraction bound all caps of fixed size. Extract a full-dimensional local limit using the interior balls. For points tending to the target fiber contract by $\min(1,\min_i 1/s_i)$ then increase coordinates to $\mathbf1$, giving convergence of the exact fibers. Failure of balance forces zero onto the boundary.

A supporting coordinate $y_1\ge0$ there is nonnegative on the whole limit by contraction. Arrange that $(y_1,y')=(1,0)$ is interior in the fiber. Blow up $y_1=\epsilon r$ and linearly normalize the $y'$ slice at $(\mathbf1,1)$ to outer radius $R$ with an interior unit ball. In the zero-dimensional transverse case omit this normalization. For $s_i,r\le T$, $T\ge1$, increase $s$ and contract to $(\mathbf1,r/T,z/T)$ in the new coordinates. Mix with $(\mathbf1,2,0)$ using weight $1/(2-r/T)\ge1/2$ on the first point. The normalized slice gives $|z|\le2TR$.

The limit as $\epsilon\downarrow0$ thus has compact caps. It contains every $(s,r,0)$ with $s_i>0,r\ge0$ by contracting the old interior point by $\epsilon r$ and increasing $s$. Closure adds the faces. The normalized interior ball and orthant translations supply full dimension, contradicting maximality.

## Limits

**ARGUED.** The centering constant is qualitative and family dependent. Maximality must include limits of further rescalings. Arbitrary translation in the fibers destroys the prescribed center.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** Check whether candidate convex epigraphs of pressure retain compact caps after extensive subtraction. A difference of convex pressures has no automatic convexity, so the argument cannot be applied directly.
