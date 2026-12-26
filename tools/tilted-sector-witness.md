---
name: A tilted Bell witness for determinant-constrained mixtures
does: Compute the exact diamond distance to a convex hull of two-sector conjugations from their determinant defect.
use_when: Convexification destroys an additive phase invariant of individual unitaries.
kind: bound
field: Quantum information
status: proved
checked: CHECKED the equal-block extension, extremal angles and chord projection by hand. Did not replay the cited circuit synthesis theorem.
source: https://arxiv.org/pdf/2612.39981 §4, Theorems 4.1–4.2, pp. 5–7
found: 2026-12-26
---

## Statement

PROVED for parity blocks of $n$ qubits. CHECKED equal-size formulation. On $\mathbb C^M\oplus\mathbb C^M$, $M\ge2$, let every allowed $W=W_1\oplus W_2$ have $\det W_1/\det W_2=e^{i\phi}$, $0\le\phi\le\pi$ (swap sectors if needed). Set $\alpha=\phi/(2M)$, $\beta=(2\pi-\phi)/(2M)$. Every convex mixture of their conjugation channels has diamond distance from the identity at least
$$2\sin\alpha\sin\beta.$$
Use the completely bounded trace norm, without a half. Equality is attained if both scalar-block pairs $(e^{i\alpha},e^{-i\alpha})$ and $(e^{-i\beta},e^{i\beta})$ are available. Reduce a block-diagonal target $V$ to identity by using $W=UV^*$.

## Why it works

CHECKED. Let $b_j$ be the normalized maximally entangled vector in sector $j$ and its copy. Test on $(b_1+b_2)/\sqrt2$ with observable $2|v\rangle\langle v|-I$, $v=(e^{i\eta/2}b_1+e^{-i\eta/2}b_2)/\sqrt2$, $\eta=\alpha-\beta$. The expectation is $2|(\mathrm{tr}(e^{-i\eta/2}W_1)+\mathrm{tr}(e^{i\eta/2}W_2))/(2M)|^2-1$. This tilt makes the determinant ratio **minus one**.

Rotate both blocks to make their summed trace real. At a constrained maximum of the cosine sum the signed angles (negate block two) have equal sine. A nonpositive cosine branch bounds the normalized sum by $(M-1)/M<\cos(\pi/(2M))$. On the positive branch the signed angles coincide modulo $2\pi$, with sum $\pi$ modulo $2\pi$, giving the cosine bound. The witness therefore reads at most $\cos(\alpha+\beta)$ against $\cos\eta$ for identity, also after mixing.

For equality, the upper off-diagonal block multiplier runs along the chord from $e^{2i\alpha}$ to $e^{-2i\beta}$. Give the second endpoint weight $\sin\alpha\cos\beta/\sin(\alpha+\beta)$ to project 1 onto it. The distance is $|z-1|$ for multiplier $z$, since deleting diagonal blocks is half the difference of identity and a sign conjugation, and the phase is another conjugation. A matrix unit attains it.

## Limits

The lower bound needs one fixed defect for every component. The two scalar corrections require a reachability proof. The paper excludes general nondiagonal two-qubit targets from its local synthesis equality.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. A center twist gives two signs, but normalized Euclidean transfer is generally neither unitary nor a mixture with this common determinant. Even at $\phi=\pi$ the gain vanishes like $M^{-2}$. Failed as a uniform route on growing sectors.
