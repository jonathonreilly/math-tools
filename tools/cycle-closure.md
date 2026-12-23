---
name: A global product constraint invisible on proper subsets
does: Compares the product law on a group cycle with the law after fixing its holonomy and gives an obstruction to inferring a pressure from local data.
use_when: Observations omit a factor of a closed product or only control a bounded set of links.
kind: counterexample
field: Probability on groups
status: proved
checked: CHECKED by Codex by Haar integration and by an explicit positive transfer example in four dimensions.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000045-pke-from-white-box-key-hiding/tex/ideal.tex#L20-L31 (The ring of permutations), https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000045-pke-from-white-box-key-hiding/tex/existence.tex#L11-L16 (Ideal programs).
found: 2026-12-22
---

## Statement

**PROVED** as the setup of note 45 for uniform permutations with fixed intervening permutations. **CHECKED** generalization. Let $X_1,\ldots,X_L$ be independent normalized Haar variables on a compact group, $L\ge2$. Put $H=a_LX_L\cdots a_1X_1$ for fixed group elements $a_i$. Then $H$ is Haar and independent of every proper subtuple. Tilting the law by any nonnegative integrable $w(H)$ of mean one leaves every proper subtuple unchanged. In a finite group one may in particular fix $H=h$.

**CHECKED** quantitative variant. On a finite group, allow independent nonuniform factors. For observed indices $S$ let $p_S(h)$ denote the probability that the ordered product equals $h$ conditional on these factors, and $p(h)=\mathbb E p_S(h)>0$. The total variation change of their joint law on imposing $H=h$ is exactly
\[
 \frac{\mathbb E |p_S(h)-p(h)|}{2p(h)}.
\]

## Why it works

**CHECKED.** Given all factors except one, left and right translations preserve its Haar law. Integrate in this factor first. For the second assertion the density ratio on the observed coordinates is $p_S(h)/p(h)$ by Bayes' formula. No commutation of factors is needed.

## Limits

**CHECKED.** A specified point of a continuous group can have probability zero. Use the tilt or choose all but one factor independently and solve the product equation for the last. Even exact equality on proper subsets says nothing about the mean of a global test of $H$. Independence of the base factors is essential.

## Tried on

- **Yang–Mills (2026-12-22) · CHECKED obstruction in a different model.** Take independent periodic two-state chains in one direction of a four-dimensional torus. There is one chain per transverse site. The symmetric stochastic transfer on a chain has entries $(1+a st)/2$ for $s,t=\pm1$, with $0<a<1$. The increments $st$ have the law of independent signs of mean $a$ conditioned on product $+1$. On $k<D$ increments the density ratio to the independent law is $(1+a^{D-k}\prod_{i\in S}X_i)/(1+a^D)$. For fixed $k$ this differs from one by at most $2a^{D-k}$. Any fixed number of observed increments on several chains is controlled by summing their marginal total variations.
- **CHECKED.** With $a=(c/D^3)^{1/D}$, fixed $c>0$ and $D^3>c$, that discrepancy tends to zero. The eigenvalues are $1,a$, so at the **same** $a$ on both tori the defect equals $16D^3\log(1+c/D^3)-8D^3\log(1+c^2/D^6)\to16c$. Varying $c$ changes the limiting defect despite the same limiting local increment laws. The chains are anisotropic and have no Wilson plaquette interaction. This kills inference from those local limits alone. It makes no assertion about SU(2).
- **ARGUED.** A useful falsifier for local-to-global conjectures about winding sectors. No specific further open problem identified.
