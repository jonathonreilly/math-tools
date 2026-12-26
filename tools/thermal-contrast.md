---
name: Gibbs commutator bound for one rotation
does: Bound a random-angle energy variance below by a squared thermal commutator moment.
use_when: A variational circuit ends in an involution and the initial state approximates a Gibbs state.
kind: bound
field: Quantum statistical mechanics
status: proved
checked: Codex checked the paired spectral weights, exact variance and two-level saturation by hand.
source: https://arxiv.org/abs/2612.40139 Appendix B, pp. 20–27, (B10)–(B12) and (B74)–(B83)
found: 2026-12-26
---

## Statement

PROVED. Let $H=H^*$ on a finite-dimensional complex Hilbert space, $L=\|H\|>0$, $\rho=e^{-\beta H}/Z$ with $\beta>0$, and $G=G^*=G^{-1}$. Put $Q=\operatorname{Tr}\rho[G,H]^*[G,H]$ and $C(\sigma)=\operatorname{Tr}\sigma(GHG-H)/2$. Then
\[
 C(\rho)\ge Q\tanh(\beta L)/(4L).
\]
If a density matrix $\sigma$ satisfies $\|\sigma-\rho\|_1\le\epsilon$, set $a=Q\tanh(\beta L)/(4L)-L\epsilon>0$. For uniform $t\in[-r,r]$, $0<r\le\pi/4$, the energy of $e^{-itG}\sigma e^{itG}$ has variance at least
\[
4a^2 \left[\tfrac18(1+\sin(4r)/(4r))+(\cos(4r)-1)/(32r^2)\right].
\]
The same holds after subtracting any multiple of its entropy. An independent random input state may be replaced by its mean in the trace-distance hypothesis.

## Why it works

CHECKED. Pair energies at distance $d>0$. Their contributions to $C$ and $Q$ are in the ratio $\tanh(\beta d/2)/(2d)$ by detailed balance and symmetry of $|G_{ij}|^2$. The minimum is at $2L$, attained for a spin with energies $\pm L$ flipped by $G$. Trace duality costs $L\epsilon$. The even energy variation is $2C(\sigma)\sin^2 t$. The odd part is orthogonal, and integrating $\sin^2 t$ and $\sin^4 t$ gives the bracket. Condition on $t$ for random inputs.

## Limits

A scalar energy shift can reduce $L$ to half the bandwidth. At zero inverse temperature the signal vanishes. The variance is local to the parameters and gives no mixing time. I did not verify the training experiments or the full simultaneous parameter perturbation estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a gap criterion. Tensor the tested two-level system with an uncoupled spectator of splitting $\delta\downarrow0$ and take $G=X\otimes I$. The contrast stays fixed while the gap vanishes. A local response alone misses low states and the global bandwidth can grow with volume.
