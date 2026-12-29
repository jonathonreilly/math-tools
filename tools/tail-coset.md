---
name: Covariant coset selection by bounded row prefixes
does: Upgrade a construction invariant under eventual fixers to one covariant under a countable quotient.
use_when: Moving the input permutes distinct rows and the residual symmetries are detected along countably many tails.
kind: construction
field: Symmetric forcing
status: proved
checked: CHECKED by Codex for the coset convention, countable bound and inverse transport. Countability of the paper’s quotient and the forcing semantics were not independently verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Partition-Principle-does-not-imply-Choice-September-24-2026/partition-principle-without-choice.pdf §§5–6, stabilizer quotient and covariant selector (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Partition-Principle-does-not-imply-Choice-September-24-2026/build/sections/quotients.tex#L400-L591)
found: 2026-12-28
---

## Statement

PROVED, abstracted in a universe with choice. Let a group $G$ act on a set $I$ and on inputs $F$, with $K\triangleleft G$ and $\Gamma=G/K$ countable. At each input let $R_i(F)\in 2^\kappa$ be pairwise distinct rows, $\operatorname{cf}\kappa>\omega$, satisfying $R_{\sigma i}(\sigma F)=R_i(F)$. For each nonidentity $\delta\in\Gamma$ fix a representative $g_\delta$ and a sequence $s_{\delta,n}\in I$ moved termwise by $g_\delta$ but eventually fixed by each $k\in K$ (tail may depend on $k,\delta$). Fix wellorders of the bounded patterns below independent of $F$.

There is a selector $c(\sigma F)=\sigma c(F)$ in $\Gamma$. For any output $G$-set and $K$-equivariant preliminary rule $f_0$,
$$f(F)=\pi f_0(\pi^{-1}F),\qquad \pi K=c(F)$$
is well-defined and $G$-equivariant. The action on a bijection transports both domain and range.

## Why it works

CHECKED. For $\alpha<\kappa$ label $\pi K$ by the tuple over $\delta$ of sequences $(R_{\pi s_{\delta,n}}(F)|_\alpha)_n$ modulo eventual equality. Right multiplication by $K$ changes only finitely many entries per sequence. Distinct cosets $\pi K,\pi'K$ separate on the detector $\delta=\pi^{-1}\pi'K$ because eventually the two indices differ at every position. Bound one distinguishing bit per tail position, then bound over all pairs. Countable cofinality is excluded, so one $\alpha<\kappa$ works. Use the least such $\alpha$ and the least pattern in its fixed order. Left translation preserves the pattern objects while permuting their labels. Replacing $\pi$ by $\pi k$ cancels $k$ against $k^{-1}$ inside $f_0$, proving the transport formula.

## Limits

The paper uses countable closure to keep bounded pattern objects in the ground universe and regularity to bound bit positions. Those serve different purposes. The preliminary ordering uses codes ignoring finite prefixes, fixed eventually by the tail subgroup. Wellordering the raw cosets would generally break covariance. No Borel selector is promised.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no direct use for gauge fixing. A continuous residual gauge group and measurable integration require much more than set-theoretic selection.
