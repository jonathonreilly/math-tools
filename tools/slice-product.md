---
name: Sharp comparison of purity and affinity to the product of the marginals
does: Traps the normalized fourth trace between two optimal powers of the affinity of the squared kernel to its own product law.
use_when: Two opposite slices of a periodic system can be sampled, and artificial deletion states introduce unwanted boundary costs.
kind: comparison
field: Positive integral operators
status: conditional
checked: Two operator inequalities and both sharpness limits derived by hand in the scan. Physical uniformity open.
source: 27 December 2026 scan §13. Motivated by https://doi.org/10.5281/zenodo.25687462 §5.1 and the library entries on slice affinity and swap affinity.
found: 2026-12-27
---

## Statement

CHECKED by hand. Let $K$ be any nonzero real symmetric nonnegative Hilbert–Schmidt kernel on a probability space. Put $a=K/\|K\|_{\rm HS}$, $J(x,y)=a(x,y)^2$ pointwise, $\mu(x)=\int J(x,y)\,dy$, $R(x,y)=\mu(x)\mu(y)$, $A=\int\sqrt{JR}$. Then
$$
 A^4\le B=\operatorname{Tr}(a^4)\le A^{4/3}.
$$
The fourth power in $B$ is operator composition. Both exponents are sharp.

## Why it works

$b=\sqrt\mu$ is a unit vector. Write $\sigma=\|a\|_{\rm op}$, so $A=\langle b,ab\rangle\le\sigma\le B^{1/4}$. Pair two rows through $a$ to get $a^3(x,y)\le\sigma b(x)b(y)$. Pair with the nonnegative kernel $a$ to obtain $B\le\sigma A$. For sharpness use two-state matrices with eigenvalues $\sqrt{1-\epsilon},\sqrt\epsilon$ as $\epsilon\downarrow0$. In the constant and alternating basis $A=\sqrt{1-\epsilon}$, whereas in the coordinate basis $A=(1-\epsilon)^{3/2}+\epsilon^{3/2}$. The two ratios $\log B/\log A$ tend to $4$ and $4/3$.

## Limits

Signs of kernel entries matter. A coarse observation increases affinity. It gives a rejection test unless reconstruction is also controlled. Rare persistent labels obstruct comparisons with unbounded log costs.

## Tried on

- Yang–Mills (2026-12-27), ARGUED. For $K=T^{D/2}$, even period $D$, $J$ is the law of opposite slices. $A\ge e^{-1/400}$ suffices for $h_D\le1/100$. A coarse binary record giving affinity below $e^{-3/400}$ kills this box. Open for a fixed physical box uniformly in the cutoff.

