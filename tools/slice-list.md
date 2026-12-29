---
name: One Fourier list for unknown affine slices
does: Finds every frequently predicted column direction modulo its hidden slice constraints with one bounded family of lists.
use_when: The predictor sees a small-bias matrix law and the conditioning equations are unavailable to the decoder.
kind: algebraic
field: Fourier analysis and PCPs
status: proved
checked: Codex checked the Fourier normalization, character count and list size by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Perfect-completeness-for-2-to-1-games-September-23-2026/paper.pdf §5.4, heavy list lemma and §4.4, bias amplification
found: 2026-12-26
---

## Statement

**PROVED.** Work over $\mathbb F_2$. Let $K=\mathbb F_2^\ell$, $W\le K$ of codimension at most $r$, $H$ finite dimensional, $V=\operatorname{Hom}(H^*,W)$. Write $\chi_\Phi(X)=(-1)^{\Phi(X)}$ for $\Phi\in V^*$. Assume $|\mathbb E_\mu\chi_\Phi|\le\lambda$ for $\Phi\ne0$. Fix $G:V\to K$, $0<\rho\le1$, $h=2^{-r\ell}$ and $\tau=\rho h/4$. Require $2^{-(\ell-r)}<\rho/8$ and $\lambda\le\min(h/2,\tau^2/2)$. Each $\sigma\in K^*$ has a list
\[
 \mathcal H_\sigma=\{\Phi:|\mathbb E_\mu(-1)^{\sigma(G(X))}\chi_\Phi(X)|\ge\tau\},\qquad
 |\mathcal H_\sigma|\le2/\tau^2 .
\]
For every $Q\le H^*$ of dimension at most $r$, $t:Q\to W$ linear, $z\in H^*$ and $k\in K$, suppose $\Pr_\mu(G(X)=Xz+k\mid X|_Q=t)\ge\rho$. Then some $\sigma$ nonzero on $W$ has a list member in
$(\sigma|_W)\otimes z+W^*\otimes Q$. Contracting that member with any $w$ such that $\sigma(w)=1$, $w\in W$, recovers $z$ modulo $Q$.

## Why it works

**CHECKED.** For $m$ listed characters choose signs aligning their correlations. Their sum has squared norm at most $m+m(m-1)\lambda$ and at least $m^2\tau^2$. The slice indicator is a signed average of the $2^{\dim W\dim Q}$ characters in $W^*\otimes Q$. Its mass is at least $h-\lambda$. Expand equality on the slice by averaging over $\sigma$. Characters vanishing on $W$ contribute at most $2^{-\dim W}$ in total, so a remaining one has absolute conditional correlation at least $\rho/2$. Multiply by the slice mass and expand its indicator. Some shifted unconditional correlation reaches $\tau$.

**PROVED** in the hidden-product construction. A nonzero bilinear bit on independent inputs, each giving either value with probability at least $1/4$ for every nonzero linear test, gives each bit with probability at least $1/16$. Indeed fix a direction witnessing nonvanishing, then condition on the first input. Summing $R$ independent such products modulo two gives bias at most $(7/8)^R$ for that test.

## Limits

Lists are separate for each of $2^\ell$ characters and their bound costs $2^{2r\ell}$. Independence of the hidden buckets must hold before conditioning on decoding success. The result controls the coset, with no guarantee of an exact representative.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Even a reduction to binary center variables would require bias bounds for all the specified tests.
- Unique Games Conjecture (2026-12-26) — ARGUED, untested. Try list decoding without knowledge of a verifier's affine constraints. Directions differing by the hidden $Q$ are an immediate ambiguity test.
