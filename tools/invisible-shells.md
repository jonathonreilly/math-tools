---
name: Separating invisible Fourier shells by growth and commutators
does: Prove that a common observation kernel is stable under shell projections even if it is nonzero.
use_when: The observation sees a fast spectral subspace and its rows decay exponentially in frequency.
kind: rigidity
field: Stochastic fluid dynamics
status: proved
checked: CHECKED the growth comparison and analytic shell extraction, with explicit domain assumptions.
source: https://arxiv.org/pdf/2612.36305v1#page=25 PDF pp. 25–27, §4, observation lemma in the short bridge argument
found: 2026-12-28
---

## Statement

**PROVED, extracted form.** On sequences of polynomial growth indexed by nonzero $k\in\mathbb Z^d$, set $D_{kk}=|k|^2$. Let $\mathcal A$ be a unital operator algebra preserving this space, $[D,\mathcal A]\subset\mathcal A$. Let $P$ be a finite-rank projection and each row of $PS$ in range coordinates decay as $O_S(e^{-\sigma_S |k|})$ for $S\in\mathcal A$, $\sigma_S>0$. Suppose $C\in\mathcal A$ commutes with $P$. For $w\in\ker P$ assume $\sum_{j\ge0}t^j PDC^jw/j!$ converges for all $t\ge0$ with norm $\le K_w e^{\gamma t}$, and on $\operatorname{ran}P$ assume $\|e^{-tC}\|\le K e^{-\gamma't}$ with $\gamma'>\gamma$. Then $N=\bigcap_{S\in\mathcal A}\ker PS$ is invariant under $D$ and every projection onto one radius $|k|=\lambda$.

## Why it works

**CHECKED.** For $v\in N$, $w=Sv$ is invisible. Commuting $D$ through $C^jS$ costs a member of the algebra, killed by $P$ on $v$. Thus $PDC^jSv=C^jPSDv$. Sum and undo the fast evolution. The norm of $PSDv$ is at most $KK_w e^{-(\gamma'-\gamma)t}$ for every $t$. Now for any row $a$ of $PS$, $\sum a_kv_k\cos(|k|t)$ is strip analytic. Its even derivatives vanish at zero by $D$-invariance and the odd derivatives by parity. Average against $\cos(\lambda t)$ on $[-T,T]$ with denominator $T$ to isolate that shell.

## Limits

Shell invariance leaves degeneracy within shells. The paper uses Fourier shifts to rule out low invisible vectors, then weak compactness of a normalized cone to get finitely many observations. I did not check the shear resolvents or PDE domain estimates. A growth gap is an input.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Open as a way to test scalar-to-full-field observability. Try Casimir shells and gauge-invariant insertion operators. First look for an invariant symmetry sector annihilated by every word. A scalar-only algebra preserving a symmetry that fixes the vacuum cannot see states in nontrivial representations of that symmetry. A spectral separation taken from the desired gap would be circular.
