---
name: Invariant Poincaré inequality after Gaussian localization
does: Derive a heat-bath gap on invariant functions from posterior gaps, posterior covariance and an inequality for observed data.
use_when: Many modes are symmetry copies and the slow observables of interest are invariant.
kind: comparison
field: Markov chains
status: proved
checked: Scan author checked the covariance derivative, conditioning direction and a bandwise version for a single score.
source: Bandeira, Chen and Rödder, https://arxiv.org/pdf/2612.35953#page=10, Lemma 2.6 and Proposition 3.11.
found: 2026-12-23
---

## Statement

On a finite spin space in Euclidean space let a finite orthogonal group preserve the law and commute with the random-site heat bath. Let $\Sigma\succeq0$ commute with the group. Set $H=\operatorname{im}\Sigma$ and $W=\Sigma X+\Sigma^{1/2}g$ for independent standard Gaussian $g$. If the same heat baths for the posteriors have Poincaré gap at least $g_*>0$ almost surely, $\|\operatorname{Cov}(\operatorname{proj}_H X\mid W)\|_{\rm op}\le B$ and $\operatorname{Var}F(W)\le C E\|\nabla_H F(W)\|^2$ for smooth invariant real $F$, the prior heat-bath gap restricted to invariant functions is at least $g_* /(1+CB)$.

## Why it works

For invariant $f$, the posterior mean $F(w)$ is invariant and differentiates to $\operatorname{Cov}(\operatorname{proj}_H X,f\mid w)$. Its squared gradient is bounded by $B\operatorname{Var}(f\mid w)$. Apply total variance and then the posterior gap. Conditioning updates on extra data only decreases their averaged conditional variance.

## Limits

The fixed posterior need not share the symmetry. Physical sectors projected away must be controlled separately. A global estimate for the original chain on non-invariant functions need not follow.

## Tried on

- Yang–Mills mass gap (2026-12-23). Open. For a slab score $Y$ and update generator $\Lambda$, test only the regression of $Y-\Lambda U$ on noisy block data and the posterior variance of the spectral band at frequency $a$. A posterior gap only of order $a$ gives no small factor on the hidden residual.
- Yang-Mills mass gap (2026-12-29), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. A covariance budget in the relevant directions would control the growth. The uniform version of order $\beta$ is false for the Wilson law: at rare reports detours of three links give order $\beta^2$. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Compared a proposed uniform order-β conditional score covariance budget with the one-link calculation in (120) of 2746. Outcome: FAILED as proposed, §1. At s of order 1/β the reported trace can have order β². That input was not rederived and says nothing by itself about overlap with a slow signal. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
