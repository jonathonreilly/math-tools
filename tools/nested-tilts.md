---
name: Depth-independent sensitivity of nested log averages
does: Bound the change from moving every exponential averaging parameter by one tolerance, independently of depth.
use_when: A multilevel variational formula needs a finite parameter grid and summing a local error at every level is too expensive.
kind: bound
field: Spin glasses and satisfiability
status: proved
checked: CHECKED by Codex by a different tilted-path proof below, including zero parameters by continuity. Lean checked the algebraic step and telescoping. The analytic argument is by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Computing-the-Random-3-SAT-Threshold-September-27-2026/article.pdf §6 sensitivity lemma and §5.4 path posterior
found: 2026-12-22
---

## Statement

PROVED. Fix a finite filtration $\mathcal F_0\subset\cdots\subset\mathcal F_d$ with trivial root, a bounded terminal variable $X$ measurable at depth $d$, and fixed conditional laws. Put $Y_d=X$ and
$$Y_{j-1}=T_{t_j}Y_j=\frac{1}{t_j}\log E(e^{t_jY_j}\mid\mathcal F_{j-1}),\qquad T_0=E(\cdot\mid\mathcal F_{j-1}).$$
For $|X|\le C$ and two positive nondecreasing parameter vectors bounded by 1 the paper gives
$$|Y_0(t)-Y_0(t')|\le(5/2)C^2e^{4C}\|t-t'\|_\infty.$$

CHECKED extension. For $a\le X\le b$ and **any two finite nonnegative parameter vectors**, with no ordering or upper cap, the constant $(b-a)^2/2$ works. Condition on the root for a nontrivial initial sigma field.

## Why it works

PROVED mechanism. The paper integrates the one-level tilted variance, sums conditional variances against the original law using the drift of the bounded values, and uses ordered parameters to bound the density from outer levels by $e^{2C}$. Consecutive equal parameters collapse to one by the tower property.

CHECKED alternative. Start with all parameters positive. Use one probability $Q$ on paths with successive conditional density factors $\exp(t_j\Delta_j)$ relative to the base law, $\Delta_j=Y_j-Y_{j-1}$. Each normalizes to one conditionally, so later factors integrate out. Differentiation of one transform and propagation through earlier transforms give
$$\partial_{t_j}Y_0=E_Q g_j,\qquad
g_j=\frac{E_Q(\Delta_j\mid\mathcal F_{j-1})}{t_j}
=\frac{E_Q(e^{-t_j\Delta_j}-1+t_j\Delta_j\mid\mathcal F_{j-1})}{t_j^2}\ge0.$$
Write $y=Y_{j-1}-a$, $z=E_Q(\Delta_j^2\mid\mathcal F_{j-1})$, $t=t_j$. Since $\Delta_j\ge-y$, the integral Taylor remainder bounds $g_j\le e^{ty}z/2$. For $ty\le1$, $(1-ty)e^{ty}\le1$, and for $ty>1$ the left side of $(1-ty)g_j\le z/2$ is nonpositive. Hence
$$2g_j\le z+2ytg_j
=E_Q\big[(Y_j-a)^2-(Y_{j-1}-a)^2\mid\mathcal F_{j-1}\big].$$
All these differences telescope under **the same** $Q$. Thus $\|\nabla Y_0\|_1\le ((b-a)^2-(Y_0-a)^2)/2$. [Tilt.lean](../work/openai/b17/Tilt.lean) checks the algebra from the Taylor and exponential bounds through the one-step inequality, and the abstract finite sum of differences. The probability and differentiation arguments here are by hand. Integrate along the segment. Boundedness justifies differentiation at positive parameters and successive continuous extension to zero. In particular one may round a long ordered list to a mesh and merge runs at a cost independent of its length.

## Limits

The kernels and leaf must stay fixed during interpolation. A parameter-dependent change of law introduces its own derivative. Unbounded $X$ requires a tail argument. For random packet sizes condition first and average the squared range. Extensive ranges destroy the gain.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Worked for a bounded diagnostic only. In the four-boundary experiment in coverage.md put $X=\log(2-G)$, of range at most $\log2$. All parameters one give $\log(2-J)$ and a mesh change of size $\eta$ costs at most $\eta(\log2)^2/2$. Open for a scale recursion. Kill it if changing exponents also changes the Wilson conditional kernels or if summing rounding costs over cells loses a power of the cutoff. ARGUED · Also useful for discretizing the hierarchy in variational approaches to diluted spin glasses.
