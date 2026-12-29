---
name: Doubled state sums from a complete set of fillings
does: Evaluates a signed state sum as a positive sum of squares by proving that boundary fillings exhaust the state space.
use_when: A reflected gluing has simpler evaluations after each boundary component is capped with a colored core.
kind: comparison
field: Quantum 3-manifold invariants
status: proved
checked: Codex checked completeness, the one-component normalization and the missing-vector failure by hand.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dky-turaev-viro-link-complements.html §§3–5 and 7, DU 2.4 and 4.6
found: 2026-12-28
---

## Statement

**PROVED** in DU 4.6. Let $L$ be a framed-representable link of $n\ge1$ components in $S^3$, $\mathcal T$ any ideal triangulation of its compact exterior, $m\ge1$ integral, $r=2m+1$, $A=e^{\pi i/r}$. Let $J_\lambda$ be the unreduced colored Jones quantum trace of a blackboard-framed braid representative, with each strand labeled by its component dimension $\lambda_i$. Use quantum integers $[k]_{A^2}=\sin(2\pi k/r)/\sin(2\pi/r)$ at this root. With full Turaev–Viro colors $0,\ldots,r-2$ and normalization $2\sin^2(2\pi/r)/r$ per nonideal vertex,
$$
\mathrm{TV}_r(\mathcal T;A)=2^{n-1}\frac{4\sin^2(2\pi/r)}r
\sum_{\lambda\in\{1,\ldots,m\}^n}|J_\lambda(A)|^2 .
$$

**CHECKED** reusable core. Suppose a gluing pairs reversed states by a Hermitian form, the cut space has dimension at most $N$, and $N$ fillings have Gram matrix $I_N$. For exterior state $v$, the double evaluates to $\sum_i|\langle e_i,v\rangle|^2$. No positivity assumption beyond those Gram entries is needed.

## Why it works

The Gram matrix proves independence, the upper dimension bound proves spanning, and the glued evaluation then follows by coordinates. **CITED** chain mail identifies the even state sum with the invariant of a double (the torus boundary gives Euler characteristic zero). Chebyshev-threaded cores give $m^n$ orthonormal fillings. A closed evaluation contributes $2\sin(2\pi/r)/\sqrt r$ before squaring. The full/even comparison and the shift from polynomial indices to dimensions supply the remaining factors.

**CHECKED** the unknot test gives one. Its colored magnitudes are $|[k]_{A^2}|$, and pairing $k$ with $r-k$ in the full sine-square sum gives $r/4$ on $1,\ldots,m$.

## Limits

I did not reconstruct chain mail, the dimension bound, the bracket comparison or the two asymptotic theorems. This is the specified odd root. Dropping the dimension check is fatal. In a positive space one unseen unit vector can contribute one while every measured amplitude vanishes.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, open.** For the SU(2) Wilson transfer use a complete spin-network basis on the cut and sum all intertwiner channels. Test an omitted electric-flux state before any truncation. The [local comparison derived here](label-purity-2026-12-24.md) retains phases and controls the cost of changing one filling. The analytic estimate is missing.
- Volume conjecture (2026-12-28) — **ARGUED, open.** A single large color suffices for a lower exponential rate. Upper bounds must hold uniformly over the growing color box. Check the candidate peak against endpoint colors first.
