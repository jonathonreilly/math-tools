---
name: Swap affinity from random coordinate reveals
does: Replaces separately observed noisy data by smaller exact marginal tables and lower-bounds the swap affinity by their mean.
use_when: Conditional observation kernels factor given latent inputs and one can control explained variance for every prior.
kind: comparison
field: Information theory and lattice gauge theory
status: proved
checked: CHECKED the integral identity, the conditional comparison and the need for unions in the doubled experiment. Paper derivation only.
source: Nick Oak, btw, research. https://github.com/btw-research/yang-mills/blob/1146726b8dac81f48c8be7b226c6ad8696e7d2a7/notes/v-heat-factor.md §2 and https://github.com/btw-research/yang-mills/blob/1146726b8dac81f48c8be7b226c6ad8696e7d2a7/notes/v-skeleton-erasure.md §§2–4. The swap comparison below is derived here.
found: 2027-01-01
---

## Statement

**PROVED · Source criterion.** A channel $K_e$ on standard Borel spaces costs $p_e\in[0,1]$ if for every prior on its input $X$ and every square-integrable $f$, $\operatorname{Var}E[f(X)\mid K_e(X)]\le p_e\operatorname{Var}f(X)$. For strictly positive measurable row densities a common bound for all priors is equivalent to bounding
$$
 1-\int FK/(\alpha F+(1-\alpha)K)
$$
by $p_e$ for every pair of rows $F,K$ and prior $0<\alpha<1$.

**CHECKED · Transfer.** Let $X=(X_i)$ and $Z=(Z_j)$ be arbitrary jointly distributed finite arrays. Read each coordinate independently given these arrays through its own channel as above, giving $Y,W$. For any pair $U,V$, define $S(U,V)$ to be the affinity between the law of two independent copies and that law with the $V$ coordinates interchanged. Take independent masks $A,B$ keeping each position $e$ with probability $1-(1-p_e)^2$. Then
$$ S(Y,W)\ge E S(X_A,Z_B). $$

## Why it works

**PROVED.** For a centered output test its conditional mean $u$ has mean zero. Match $u_+d\mu$ to $u_-d\mu$ for the input law $\mu$. At a matched pair $a,-b$ of nonzero values use probabilities $b/(a+b),a/(a+b)$, weighting by $1/a+1/b$ times the matched mass. This decomposes the prior into centered binary tests and the zero part. The dual variance inequality is linear in that mixture and the binary variance ratio is the displayed integral subtracted from one.

**CHECKED.** For input densities $a,b$ with respect to their sum, let $m_t=(1-t)a+tb$. The centered score $(a-b)/m_t$ under $m_t$ turns into the corresponding output score by conditional expectation. Its variance contracts by $p_e$, exactly the contraction under an independent flag that reveals the input with probability $p_e$. Integrate using
$$
 1-\int\sqrt{ab}=\pi^{-1}\int_0^1\sqrt{t(1-t)}\int (a-b)^2/m_t\,dt.
$$
Substitution $t=\sin^2 u$ gives the identity. Apply it under the ordinary and swapped hypotheses, conditional on all other outputs, and integrate conditional affinities with geometric-mean side weights. Replace each channel in the doubled experiment in turn by the flagged reveal. Affinity weakly decreases. The flags have equal laws under both hypotheses. Revealing the union on each side for both copies only decreases affinity again, yielding the stated expectation.

## Limits

**CHECKED.** With a common fair bit, one side observed perfectly and the other revealed with probability $p$, affinity is $1-p+p^2/2$. Reusing just one mask would give $1-p/2$, too large for $0<p<1$. The original prior alone also cannot certify replacement after other outputs have been seen.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **CHECKED · Worked for a reduction.** Long straight products on a four-dimensional grid allow a subcritical disclosure mask by the heat-product entry. Nearby observations may still be correlated under the original Wilson marginal. **ARGUED · Failed at the decoder spacing.** Compare identity exteriors with a central flip at one endpoint. The channel then needs a reveal cost tending to one.
