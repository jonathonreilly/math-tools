---
name: Isolating a transfer eigenvalue with twisted moment caps
does: Combine short sector traces with one long lower bound to force a dominant line and bound both purities.
use_when: A transfer has symmetry multiplets and a variational lower bound is easier than resolving its second eigenvalue.
kind: bound
field: Quantum spin chains
status: proved
checked: Codex checked sector inversion, cap and residual estimates analytically. Lean verified the second filter arithmetic and cap margin. Thermal and trial certificates were not replayed.
source: OpenAI math, [§3, sector moments](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-periodic-spin-one-Haldane-gap-September-24-2026/build/transfer.tex#L160-L215), [§5, capped masses and the second initialization](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-periodic-spin-one-Haldane-gap-September-24-2026/build/initialization.tex)
found: 2026-12-22
---

## Statement

**PROVED · Abstract form of the length 72 argument.** At a fixed inverse temperature $b$ let a compact self-adjoint spatial transfer have real lists $J,N$ with the full spectrum $J\sqcup N\sqcup N\sqcup N$, counting multiplicity. Let $M_k=J_k+3N_k$ be the trace of its $k$-th power, with $J_k,N_k$ the corresponding power sums. Assume absolute convergence at the orders used. Take even $h\ge2$, integer $s\ge1$, $n=sh$. Suppose
$$
 J_h\le m,\quad N_h\le d,\quad |J|\le U,\quad |N|\le V,\quad M_{2n}\ge L>0
$$
where absolute bounds apply to each eigenvalue. Write $C(a,c,r)=q c^r+(a-qc)^r,\ q=\lfloor a/c\rfloor$ for $a\ge0,c>0,r\ge1$. If $0<\ell\le U,\ V>0$ and
$$
 C(m,\ell^h,2s)+3C(d,V^h,2s)<L,
$$
some $J$-eigenvalue has modulus $>\ell$. Remove one such value. For $k=n,2n$ the remaining full moment is bounded by
$R_k=(m-\ell^h)^{k/h}+3C(d,V^h,k/h)$.
Thus
$$
 \frac{M_{2n}}{M_n^2}\ge(1+R_n/\ell^n)^{-2}.
$$
If also $M_{2n}=Z_{2n}(b)$ and $Z_{2n}(2b)\ge L_2>0$, physical purity is at least $L_2/(U^{2n}+R_{2n})^2$. For $b>0$ a single normalized trial state of energy at most $E$ supplies $L=e^{-bE},\,L_2=e^{-2bE}$ for a Gibbs trace in the same energy convention.

## Why it works

**CHECKED.** For a commuting Klein four action whose nontrivial characters are cycled by a symmetry, one nonidentity twist has signs $+,-,-$ on three equivalent lists. Its trace $P_k=J_k-N_k$ gives $J_k=(M_k+3P_k)/4,\ N_k=(M_k-P_k)/4$. To obtain a cap $U$ from noisy moments $a_j\pm\epsilon_j$, choose $F(x)=\sum f_jx^j\ge0$ on the real line. Require $F(x)>\sum(f_ja_j+|f_j|\epsilon_j)$ on both exterior rays $|x|\ge U$. A single violation would exhaust the budget. Odd moments retain their signs.

Among numbers in $[0,c]$ of total at most $a$, the vector filled to the cap and then with one remainder majorizes every finite truncation. Convexity and passage to the limit give $C$. Apply this to the $h$-th powers before removing the large term. After removal, raise the residual $J$ mass to $k/h$ and keep the cap on the other lists. Retaining the removed weight alone in the numerator gives the spatial bound.

## Limits

**CHECKED.** Uniqueness in modulus needs more, for example $R_n<\ell^n$. There is no dimension factor to discard. A sector repeated $g$ times with aggregate mass $a$ costs $gC(a/g,c,r)$. Accidental degeneracies inside $J$ carry no such discount. **PROVED** in the paper with $h=12,n=36$, sector filters and integer matrix-product trials.

**CHECKED · Numerical scope.** From the displayed $b=49/4$ centers with error $30\cdot10^{-6}$, [Filters.lean](../work/openai/b09/Filters.lean) recomputes both upper sums using the actual polynomial coefficients, checks the four exterior endpoints and gives $m=1.0657205,d=0.2783155$. The filters are $x^4$ times the squares of $7+17x-280x^2-185x^3+1000x^4$ and $12-394x^2+1000x^4$. For the first, substituting $\pm(1+y)$ gives strictly positive coefficients on either ray for $y\ge0$. For the second, $4x(1000x^2-197)>0$ on $x\ge0.872$ and the polynomial there starts positive. These monotonicity checks are by hand. With $U=1.00139,V=0.872,\ell=0.999$, [Spin.lean](../work/openai/b09/Spin.lean) checks the cap sum is below $0.9307$ and the [rounded updates](coupled-purities.md) from the paper's bounds $L=L_2=1$. I did not verify the underlying input tables, the energy trial or the full spin-chain gap.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Use electric flux twists on a cubic spatial torus. Under axis permutations the eight binary labels have orbit sizes $1,3,3,1$. Treat both singletons separately. On a rectangle retain only permutations preserving the sides. First test the neutral sector alone. If its capped moment can already pay the long lower bound without a dominant line, charged-sector estimates cannot force one by this test. See the [trial using half-cylinder amplitudes](../coverage/openai.md).
- **ARGUED · Higher integer-spin Haldane problem (2026-12-22), untested.** Check a short twisted trace against a periodic energy trial. Stop if the trace error times the filter coefficient norm exceeds the exterior margin.
