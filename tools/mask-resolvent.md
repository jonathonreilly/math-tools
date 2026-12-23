---
name: Resolvent compression with an adaptive projection
does: Control the full Hilbert–Schmidt change by the imaginary spectral weight on the discarded subspace.
use_when: The part removed from a Hermitian operator depends on information gained during the calculation.
kind: bound
field: Spectral theory
status: proved
checked: Codex checked the Cayley transform argument and an equality example.
source: Hexagon 2612.05921v1 [Appendix G, Lemma 3, (G14), pp. 33–34](https://hexagonmath.org/pdf/2612.05921v1#page=33)
found: 2026-12-22
---

## Statement

PROVED. For a finite Hermitian matrix $B$, any orthogonal projection $P$, $Q=I-P$, and $\eta>0$, put $F(B)=B(I-i\eta B)^{-1}$ and $\Im X=(X-X^*)/(2i)$. Then
$$\eta\|F(B)-F(PBP)\|_{\mathrm{HS}}^2\le2\,\mathrm{Tr}(Q\Im F(B)).$$
This is pathwise even when $P$ depends on $B$. If $B=(H-E)^{-1}$ exists, $F(B)=(H-E-i\eta)^{-1}$.

## Why it works

CHECKED. Put $R=(I-i\eta B)^{-1}$ and $C=P+i\eta F(PBP)$, the compressed inverse on the active space and zero elsewhere. Then $P(I-i\eta B)(R-C)=0$, so $\mathrm{rank}(R-C)\le\mathrm{rank}\,Q$. Both $2R-I$ and $2C-I$ are unitary, including the $-I$ block of the second. Hence $\|R-C\|\le1$. Expand $\|R-C-Q\|_{\mathrm{HS}}^2$ and use $QC=0$ to obtain at most $2\,\mathrm{rank}\,Q-2\Re\mathrm{Tr}(QR)$. Substitute $R=I+i\eta F(B)$.

Sharpness check. With $\eta=1$, $P=\mathrm{diag}(1,0)$ and $B$ with rows $(1,-2),(-2,2)$, the inverse of $I-iB$ has rows $(1-2i,-2i),(-2i,1-i)$ divided by $3-3i$. Thus $\Re R_{22}=1/3$ and $\|R-C\|_{\mathrm{HS}}^2=1$, giving equality at $4/3$.

## Limits

Compress the input to $F$, not the original $H$ before inverting. An energy-dependent mask still needs integrated tail control. This complements the existing exceptional-resolvent sum rule. I did not check the full weak-disorder estimates.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, priority test, open. Use a sector projection in a finite transfer approximation and charge the discarded sector's spectral weight. If it contains even one near-resonant mode, the trace price may be of order $1/\eta$. A count of omitted sites cannot substitute for this test.
