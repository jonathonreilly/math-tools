---
name: Quenched probe limits without inverse moments
does: Turn summable unnormalized Fourier errors into almost-sure recovery or weak convergence on a single set of environments for all parameter values.
use_when: A positive random normalizer is continuous in the parameter but has an uncontrolled lower tail.
kind: local-to-global
field: Probability in random environments
status: proved
checked: Codex checked the order of quantifiers, the two Fourier averaging arguments and the tightness step by hand. The field estimates are inputs.
source: https://doi.org/10.5281/zenodo.25646528 §§2–4, pp. 5–7, Lemma 2.6 and Theorems 3.1 and 4.1
found: 2026-12-26
---

## Statement

PROVED, abstracting the two normalization steps. Let \(\omega\) have probability law \(\Gamma\). For \(u\in\mathbb R\), let \(Q_{\omega,u}\) be probability laws of a sample on which real probes \(S_n\) are observed. Assume a common weight \(Z_{\omega,u}>0\), almost surely continuous and strictly positive for all \(u\). Use jointly measurable versions, continuous in \(u\) for the weighted Fourier errors below. Supremum norms in \(u\) are taken on \(I=[-R,R]\), for every positive integer \(R\).

* For recovery, let \(D_{n,u}=S_n-b_n(u)\), where \(b_n(u)\to b(u)\) for all \(u\). Suppose
\[
 \sum_n\int_0^1 E_\Gamma \sup_{u\in I}
   \left|Z_{\omega,u}\big(Q_{\omega,u}(e^{izD_{n,u}})-1\big)\right|\,dz <\infty .
\]
Then on a single full set of environments, for **every** \(u\), \(S_n\to b(u)\) almost surely under \(Q_{\omega,u}\). Two different limits distinguish the corresponding laws on the probe record.
* For weak convergence let \(\phi_{n,\omega,u}(v)\) be characteristic functions in \(\mathbb R^d\), and \(\phi_{\omega,u}(v)\) limiting characteristic functions continuous in \(u\). If on every integer cube \(K\) centered at zero,
\[
 \sum_n\int_K E_\Gamma\sup_{u\in I}
 |Z_{\omega,u}(\phi_{n,\omega,u}(v)-\phi_{\omega,u}(v))|^2\,dv<\infty ,
\]
then almost surely for every \(u_n\to u\) the laws with transforms \(\phi_{n,\omega,u_n}\) converge weakly to the law with transform \(\phi_{\omega,u}\). A deterministic or almost-sure approximation error tending to zero locally in \(L^2(dv)\) uniformly over \(I\) may be added **after** division.

## Why it works

CHECKED. Obtain a supremum estimate by the one-dimensional Sobolev inequality if the weighted error and its \(u\)-derivative are controlled in \(L^2(I)\). Keep the weight inside the sum through Tonelli. Only on the resulting common event divide by the positive compact minimum of \(Z\). No negative moment of \(Z\) occurs.

For recovery integrate \(1-\cos(zD)\) over \(0\le z\le1\) to get \(1-\sin D/D\gtrsim\min(1,D^2)\) by Taylor expansion near zero and compactness away from zero. Apply the first Borel–Cantelli lemma under each conditional law. For the second assertion use local \(L^2\) convergence along the chosen sequence. Averaging \(1-\Re\phi\) over \([-h,h]^d\) controls half the mass outside \(\|x\|_\infty\le2/h\) because the product of sinc functions there has modulus at most \(1/2\). Continuity at zero gives tightness. Any weak limit has the prescribed transform almost everywhere by the integral convergence, hence everywhere by continuity.

## Limits

The common event concerns the environment. Samples of conditional probability one can depend on the strength. Spin-only observation after averaging away the environment can destroy singularity. A normalizer varying with \(n\) needs a joint positive lower bound or a separate error estimate. The paper's probe rates use moment tensors, chaos estimates and an assumed positive disintegration. I did not certify those model inputs.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no direct gap use. In a random boundary decomposition check whether the unnormalized errors are summable while the same positive weight works through refinement. A compact minimum tending to zero with the cutoff defeats this deduction. Almost-sure distinguishability of measures does not imply a gap.
