---
name: Cumulant flattenings from two Appell series
does: Bound every matrix flattening of a cumulant from a polynomial Poincaré inequality, with no dimension factor.
use_when: Test tensors on the two sides of a cumulant can be entangled within each side.
kind: bound
field: Probability
status: proved
checked: Codex summed the ordered split multiplicities exactly by a bivariate majorant and kernel-checked the discrete convolution in work/Split.lean.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Subpolynomial-query-complexity-for-well-conditioned-log-concave-sampling-September-26-2026/article.pdf §3, all-split cumulant bound
found: 2026-12-26
---

## Statement

PROVED. Let $S\in\mathbb R^D$ have moment generating function $M$ finite around zero and satisfy $\operatorname{Var}P(S)\le C_P\,\mathbb E|\nabla P(S)|^2$ for every real polynomial. For $n\ge2$ flatten $\nabla^n\log M(0)$ across any $j+k=n$, $j,k\ge1$, into a map between Euclidean tensor spaces (Frobenius norms). The paper bounds its operator norm by $C^n n^{Cn} C_P^{n/2}$ with $C$ absolute.

CHECKED sharpening by hand. The same hypotheses give
$$\|\operatorname{Flat}_{j,k}\kappa_n(S)\|_{\rm op}\le (n-1)!\,C_P^{n/2}.$$
No density or centering assumption is needed.

## Why it works

PROVED. Define $P_a(s)$ by differentiating $e^{\theta\cdot s}/M(\theta)$ at zero $a$ times. Each derivative of order less than $a$ in $s$ has expectation zero. The last derivative of $T:P_a$ is $a!\operatorname{Sym}T$. Iterate Poincaré componentwise, then use Cauchy–Schwarz. The $(a,b)$ derivative of
$$G(x,y)=M(x+y)/(M(x)M(y))$$
has operator norm at most $a!b!C_P^{(a+b)/2}$ for positive $a,b$. Pure terms of $G-1$ vanish. Mixed derivatives of $\log G$ give precisely the desired split.

CHECKED. In the log expansion the factors are tensor products up to permutations on each side, so their operator norms multiply. Divide by the two factorials as in an exponential series, and strip off $C_P^{n/2}$ (if $C_P=0$, coordinates are constant). The absolute coefficient majorant is
$$\sum_{m\ge1}\frac1m\left(\frac{XY}{(1-X)(1-Y)}\right)^m
=\log(1-X)+\log(1-Y)-\log(1-X-Y).$$
At mixed degree $(j,k)$ this gives $\binom{n}{j}/n$. Restoring $j!k!$ gives the displayed constant. An independent count at fixed $m$ gives $\binom{j-1}{m-1}\binom{k-1}{m-1}/m$ after dividing out factorials. Multiply by $j$ and use $j\binom{j-1}{m-1}=m\binom j m$. Then sum $\binom j m\binom{k-1}{k-m}$ for $1\le m\le k$ to get $\binom{j+k-1}k$. The last finite convolution alone is kernel-checked in [Split.lean](../work/openai/b29/Split.lean) as `Mixed.mixedCoefficient j (k-1)`. The analytic argument and conversion to factorials are hand checks. No optimality claim.

## Limits

A bound on rank-one test directions alone would miss this result. A closed contraction still costs dimension. For $d$ independent standard Gaussians the covariance has operator norm one and trace $d$. A volume-uniform Poincaré constant for the full target law would be a substantial input.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Worked at one integration by the hand argument in [tilted link derivatives](tilted-link-jets.md). Open for larger blocks. Use a conditional fluctuation law on one gauge-fixed block, with residual zero modes removed, and take $S$ to be its boundary response. A Lipschitz bound $L$ and conditional Poincaré constant $C$ would give $C_P\le CL^2$ by the chain rule (assuming the inequality applies to the compositions). Test this on growing blocks in rescaled variables. Kill the proposal if a normalized transverse direction has divergent variance or if closing the block costs the face area without cancellation. This estimate alone also applies to a Gaussian photon.
