---
name: Arbitrary collar roots with bounded horizontal ramification
does: Extract even p-power roots of a coordinate on every sheet of a long middle annulus using only prime-to-p horizontal indices.
use_when: A local gluing requires a high-order root but allowed branch indices are fixed.
kind: construction
field: Nonarchimedean uniformization
status: proved
checked: CHECKED by Codex for the genus, lattice correction on overlaps, Laurent coefficient bounds and strict convergence margin.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-p-adic-section-conjecture-October-6-2026/main.pdf §5, division in the torus uniformization and the auxiliary cover
found: 2026-12-26
---

## Statement

**PROVED.** Let $k/\mathbb Q_p$ be finite, $\Omega=\widehat{\bar k}$, $v=-\log_p|\cdot|$, $v(p)=1$. Fix an odd prime $\ell\ne p$. For $m\ge1$ an integer, take an integer $D>v_p(m)+1/(p-1)$ and $\alpha\in\bar k^\times$ with $a=v(\alpha)>2D$. There is a smooth proper connected curve $Q/\bar k$ finite over $\mathbb P^1$ with all ramification indices dividing $\ell$ on which $T$ has an analytic $m$th root over $\Omega$ on the **whole** inverse image of $D<v(T)<a-D$.

## Why it works

**PROVED.** Normalize $y^\ell=T(T-1)/(T-\alpha)$. Four total branch points give $2g-2=-2\ell+4(\ell-1)$, hence $g=\ell-1$. Blowing up $(T,\alpha)$ separates the pairs. The function at the node is $(T-1)/(1-\alpha/T)$, a unit with residue $-1$. The two rational components upstairs meet in $\ell$ parallel edges. By CITED toric uniformization and tropical Abel–Jacobi compatibility, on each edge the character of the cycle formed by subtracting a different oriented edge has slope one. On its annulus the lifted character is $cT(1+h)$ with $h_0=0$.

**CHECKED.** Dominance up to both endpoints gives $|h_n|\le1$, $|h_{-n}|\le p^{-an}$ for $n>0$. Thus $v(h)\ge\min(v(T),a-v(T))>D$. The series $\exp(\log(1+h)/m)$ converges locally since its argument has valuation $>1/(p-1)$.

For the character root, pull the Abel–Jacobi map back along $[m]$ on the Jacobian. In the torus uniformization with free period lattice $\Lambda$, write $u$ for the original torus lift and $t$ for a local lift of a division point. The class of $t^m/u$ modulo $\Lambda^m$ is locally constant and independent of the lift. On each clopen class fix a representative $\lambda$ and adjust by periods so $t^m=\lambda u$. The adjusted lifts agree because $\Lambda[m]=0$. Divide the character of $t$ by a constant root of the character of $\lambda$, then remove $c^{1/m}$ and the unit root. Any connected component works since $[m]$ is étale in characteristic zero.

## Limits

Horizontal indices stay small. Total degree need not. The analytic roots need not descend to the algebraic field. A shorter annulus can lose the margin for the wild unit. Uniformization and the slope identification were not independently rebuilt.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Small local branch indices do not bound the number or weight of transfer states.
- Grothendieck section conjecture (2026-12-26) — PROVED use in the paper’s local completion argument. ARGUED, open for number fields where one needs compatible choices at different valuations.
