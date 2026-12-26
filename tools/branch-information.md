---
name: Critical information from binary fusion
does: Balances an explicit loss in signal fusion against weak observation noise to recover attenuation at exact branching criticality.
use_when: A linear second-moment recursion has eigenvalue one and two branches remain conditionally independent.
kind: decay-and-gaps
field: Probability and statistical mechanics
status: proved
checked: CHECKED by Codex by a second expansion of the fusion loss, an ancestor count and the conditional shift estimate. Infinite posterior construction taken from §2.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-sharp-factor-of-IID-threshold-for-the-free-Ising-model-on-regular-trees-September-26-2026/article.pdf §3, binary fusion, critical information and conditional attenuation
found: 2026-12-22
---

## Statement

**PROVED.** For two observations in standard Borel spaces independent given a fair sign, let \(U,V\) be their single-observation posterior means of that sign. Assume symmetric marginal laws and \(|U|,|V|<1\) almost surely. The joint posterior has second moment
\[
 EU^2+EV^2-E_{\otimes}\frac{U^2V^2(2-U^2-V^2)}{1-U^2V^2}.
\]
Here the last expectation uses independent draws from the marginals. If both magnitudes are \(\le\theta<1\), the loss is at least \(2(1-\theta^2) EU^2 EV^2\).

On the \(d=b+1\) regular tree, \(b\ge2,\ \theta=b^{-1/2}\), broadcast a uniform sign with independent edge multipliers \(\pm1\) of mean \(\theta\). Give each site independent Brownian noise \(B_v\) independent of the broadcast and observe \(X_v(s)=s\sigma_v+B_v(s)\) through time \(t>0\). Write \(Y_{v\to w}\) for the inverse hyperbolic tangent of the posterior mean at \(v\) given just observations in its component after removing edge \(vw\). With \(\omega=\min(\sqrt t,1)\), \(M=E\tanh^2 Y_{v\to w}\), and \(a(h)=(1-\tanh^2h)/(1-\theta^2\tanh^2h)\),
\[
 \omega/5\le M\le C_b\omega,\qquad
 E\left[\prod_{i=1}^r a(Y_{v_i\to v_{i-1}})^2\mid
   \sigma_{v_0},\ldots,\sigma_{v_r}\right]\le e^{-c_b\omega r}
\]
for any fixed simple path. Thus the expected sum over all endpoints of the product multiplied by \(\theta^{2r}\), including the root, is at most \(1+d/(b c_b\omega)\).

## Why it works

**CHECKED.** The sign-\(\eta\) likelihood relative to a signal's marginal is \(1+\eta U\). The two-signal law has product density \(1+UV\) and posterior \((U+V)/(1+UV)\). Symmetrizing its squared expectation in \(V\) gives the stated loss. Fuse just two child signals, each of variance \(\theta^2 M\), before using subadditivity for the rest. Then
\[
 M\le b\theta^2 M-2(1-\theta^2)\theta^4 M^2+t+t^2 .
\]
The linear term cancels. For the lower bound use the statistic \(\sum_{|u|<n}\theta^{|u|} X_u(t)\) in a rooted branch. Its correlation with the root sign is \(tn\), its second moment at most \(tn+t^2n^3\). For depths \(i,j\) and common ancestor depth \(k\), there are at most \(b^{i+j-k}\) ordered pairs, each contributing \(b^{-i-j+k}\) before the \(t^2\) factor. Project onto the observations and take \(n=\lfloor t^{-1/2}\rfloor+1\) for \(t\le1\), otherwise \(n=1\).

**PROVED, CHECKED.** The additive side message \(G=\operatorname{atanh}(\theta\tanh Y)\) is bounded by \(\beta=\operatorname{atanh}\theta\). Conditioning on its attaching sign \(\eta\) tilts by \(1+\eta\theta\tanh Y\), preserving the second moment and leaving variance at least \((1-\theta^2)\theta^2 M\). Uniformly over shifts \(z\), \(E\tanh^2(z+G)\ge c_\beta\operatorname{Var}G\) by compact comparison for \(|z|\le\beta+1\) and saturation outside. Use \(a^2\le1-(1-\theta^2)\tanh^2\). Integrate one untouched side component per site, starting at \(v_1\). Later factors exclude that component. The shell count cancels \(\theta^{2r}\).

## Limits

The sharp loss is used before the posterior grows past the single-edge bound. Truncating branches at fixed depth loses the square-root gain. Conditioning on data that already reveal the side messages invalidates the variance floor. The constants are degree dependent.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, failed for a direct transplant.** A center sign does not separate the two sides of a Wilson slab. Even at fixed sign of the trace of a boundary holonomy, the trace magnitude varies and couples to adjacent plaquettes. Test two outgoing likelihoods conditional on the proposed separator. A residual covariance invalidates the product density. A full boundary configuration separates, but is no longer a binary channel.
- **Tree broadcasting · ARGUED.** In multistate reconstruction near the Kesten–Stigum threshold, compute the quadratic fusion term in the leading eigenspace first. Indefinite sign would rule out this argument.
