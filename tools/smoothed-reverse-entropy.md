---
name: Reverse entropy by conditional Gaussian smoothing
does: Converts forward proposal entropy into simultaneous lower bounds for target-dependent events.
use_when: The proposal may miss modes but a common latent marginal leaves strongly convex conditional laws.
kind: comparison
field: Spin glasses and probability
status: proved
checked: Codex derived the conditional entropy split, transport factor and event exponent by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-typical-start-upper-bound-for-low-temperature-SK-Glauber-dynamics-September-24-2026/paper.pdf §5, (8)–(10)
found: 2026-12-22
---

## Statement

**PROVED** in the Gaussian spin setting. **CHECKED** in this form. Let $P,Q$ be laws of $(X,G)$ with $X$ finite, the same $X$ marginal, and the same standard Gaussian $G$ marginal in $\mathbb R^m$. For every supported $x$, suppose $P(dg\mid x)\propto e^{-U_x(g)}dg$ with $\nabla^2 U_x\succeq I$, and $K=D(Q\|P)<\infty$. Write $\pi_g=P(X\in\cdot\mid g)$. Pass $G$ through $B=\sqrt{1-\delta}G+\sqrt\delta Z$ with independent standard normal $Z$ and $0<\delta<1$. Let $\nu_b$ be the conditional law of $X$ given $B=b$ under the noised proposal. Then
\[
 E D(\pi_G\|\nu_B)\le L:= E D(\pi_G\|\pi_B)+(1-\delta)K/\delta .
\]
Here $\pi_B$ evaluates the original kernel at the new argument. If $L<\infty$, with probability at least $1-\eta$ over $(G,B)$, every event $A$ with $\pi_G(A)\ge s>0$ has
$\nu_B(A)\ge\exp[-(L/\eta+\log 2)/s]$ for $0<\eta<1$. One can select the event after seeing both inputs.

## Why it works

**CITED** quadratic transport bounds the squared coupling cost conditional on $x$ by twice the conditional forward entropy. **CHECKED** the KL between Gaussian output kernels in either order is $(1-\delta)\|g-h\|^2/(2\delta)$. Mixing paired kernels and summing over $x$ gives the reverse joint bound. Insert $P(X\mid B)$ in the log ratio. The first expected term is the conditional mutual information, minimized over predictors using $B$, hence bounded by the trial predictor $\pi_B$. The second is exactly the reverse joint divergence since the base marginals agree. Markov followed by binary data processing gives the event bound in one shot.

## Limits

Strong convexity is needed only on the reference fibers for this proof. In the paper the conditional potential is quadratic plus a convex log partition function minus a linear energy. The price blows up at zero noise. For linear energies with coefficient norm at most $C\sqrt n$ on $2^n$ spins, a Gaussian maximum gives smoothing loss $O(Cn\sqrt\delta)$. I did not verify the proposal's full finite-size entropy estimate.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · untested.** Try a Gaussian observation of gauge-invariant boundary variables with a tractable joint proposal. First check the two exact marginals and whether the smoothing loss stays bounded in physical units. A cost per fine link kills this use. Coverage alone gives no trace bound.
- **ARGUED · Low-temperature spin glass mixing (2026-12-22) · open.** Test on mixed models by finding a proposal with subextensive forward entropy and the required spin symmetry. A field can break the common marginal.
