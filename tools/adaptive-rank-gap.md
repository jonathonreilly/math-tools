---
name: Absorbing an unbounded multiplicity before comparing ranks
does: Use an exact cut comparison and a reciprocal accuracy to obtain comparison witnesses bounded independently of the multiplicity.
use_when: A norm approximation fixes a large finite covering number before a separate tracial approximation can be tuned.
kind: comparison
field: C*-algebra comparison
status: proved
checked: CHECKED by Codex by splitting finite, zero and infinite target ranks and deriving the witness bound.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cuntz-comparison-and-Jiang-Su-absorption-September-23-2026/paper.pdf — §6, uniform rank gap, and §11, adaptive rank gap (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cuntz-comparison-and-Jiang-Su-absorption-September-23-2026/build/sections/comparison.tex#L244-L382)
found: 2026-12-26
---

## Statement

PROVED, isolated comparison step. Let $A$ be an exact C*-algebra with almost unperforated Cuntz semigroup, meaning $(m+1)x\le my$ implies $x\le y$ for $m\ge1$. Let $u,y,b$ be positive contractions, $0<\epsilon<1$, $k,L\ge1$ integers, $0<\eta\le\epsilon/(4k)$. Put $v=(u-\epsilon)_+$, $w=(y-\epsilon/32)_+$. Suppose $[b]\le kL[w]$ in the Cuntz semigroup and, for every lower semicontinuous extended trace with finite support rank $d_\tau(b)$,
$$
 d_\tau(v)\le\frac{2\eta}{\epsilon L}d_\tau(b).
$$
Then $v\precsim w$, and for each $\delta>0$ some $r\in A$ has
$\|r^*yr-v\|<\delta$, $\|r\|^2\le32(1+\delta)/\epsilon$. Here $a\precsim b$ means norm approximation of $a$ by $x^*bx$, and $[a]$ is its class under mutual comparison.

## Why it works

For finite target rank, the exact comparison first forces $d_\tau(b)$ finite, then cancels $L$ and yields $d_\tau(v)\le d_\tau(w)/2$, including rank zero. At infinite target rank this inequality is automatic. Apply §6's rank-gap lemma, which uses the representation of functionals by traces under exactness and a CITED comparison criterion. Choose $x$ with $\|x^*wx-v\|<\delta$ and set $r=q(y)x$, $q(t)=\sqrt{(t-s)_+/t}$, $s=\epsilon/32$, $q(0)=0$. CHECKED $q(t)^2\le (t-s)_+/s$, so $\|r\|^2\le\|x^*wx\|/s$.

## Limits

Fix $L$ **before** requesting the trace accuracy. An $o(1)$ error multiplied by a varying $L$ need not vanish. In the paper a gap between cuts at $\epsilon/22$ and $\epsilon/20$ makes the comparison exact at each good coordinate before multiplication. The bound diverges with shrinking spectral margin. I did not reprove the localized central cone construction.

## Tried on

- Yang–Mills (2026-12-26). ARGUED test proposed truncations of a transfer trace. Demand a remainder linear in the inverse multiplicity after the finite representation cutoff is fixed. If increasing accuracy itself changes that cutoff, the argument is circular. Rank comparison also loses eigenvalue weights. No physical estimate established.
