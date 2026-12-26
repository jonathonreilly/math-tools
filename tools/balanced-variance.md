---
name: Integrable within-phase variance under a balancing tilt
does: Convert displacement of two conditional means into a summable bound for changes of measure.
use_when: A bounded law concentrates at two ends at unknown rates and overlapping time intervals would count the same error repeatedly.
kind: multiscale
field: Probability
status: proved
checked: CHECKED by hand the differential inequality, constants, entropy derivative, overlap sum and one-link test.
source: https://hexagonmath.org/2612.08122v1 Lemmas 3.1–3.2 and 7.1, §7.6 at the end of the zero-tracking argument
found: 2026-12-26
---

## Statement

PROVED. Let a probability law on $[-K,K]$, $K>0$, have both endpoints in its support. Split by sign, dividing an atom at zero equally. Choose the unique real $a(T)$ so the two pieces weighted by $e^{Tx^2/2+a(T)x}$ have equal mass. Normalize separately to laws $\pi_\pm(T)$ with means $m_\pm$ and variances $v_\pm$. Then $m_\pm\to\pm K$, $a'\to0$ and $v=v_++v_-$ is integrable at infinity. CHECKED explicit version, for $m_+/2+a'\ge c>0$ and $-m_-/2-a'\ge c$ throughout $[T,\infty)$,
$$\int_T^\infty v\le (2K-m_+(T)+m_-(T))/c.$$
Eventually one may take $c=K/4$. If $|a'|\le A$ on $[T,T+l]$, then for either sign
$$D_{\rm KL}(\pi_\pm(T+l)\Vert\pi_\pm(T))\le (K+A)^2\int_0^l t v_\pm(T+t)\,dt.$$
For nondecreasing $T_i\ge T$ and $\Theta>0$, the sum over $i\ge0$ of $2^{-i}\int_0^{\Theta 2^i} t v(T_i+t)\,dt$ is at most $2\Theta\int_T^\infty v$.

## Why it works

CHECKED. The log mass ratio is strictly increasing from minus to plus infinity, with derivative $m_+-m_-$. At trial shifts $\pm\epsilon T$ the favored endpoint dominates exponentially, hence $a=o(T)$ and each half concentrates at its own end. Differentiating the equality gives $2a'(m_+-m_-)=E_-X^2-E_+X^2$. For $D=X-m_+$,
$$m_+'=(m_++a')v_++E_+D^3/2\ge(m_+/2+a')v_+$$
since $D\ge-m_+$. Reflect and integrate. For log weight increment $\phi_t=tx^2/2+(a(T+t)-a(T))x$, the entropy derivative is $\operatorname{Cov}(\phi_t,\dot\phi_t)$. Use two independent copies and the Lipschitz constants $(K+A)t,K+A$. At fixed time $u$ the contributing weights $(u-T_i)/2^i$ start at most $\Theta$ and at least halve at each next contributing index.

## Limits

CHECKED. There is no total-variance bound of this kind. Equal point masses at $\pm K$ give $v=0$ and total variance $K^2$. Endpoint mass controls onset. The paper's much longer passage estimates turning this into motion of complex zeros were not independently verified.

## Tried on

- Yang–Mills mass gap (2026-12-26) · CHECKED negative test. Condition on all links except one in a four-dimensional Wilson box of side at least three, setting its six staples to the identity. Under Haar the scalar $X=\operatorname{Re}\operatorname{tr}U/2$ for SU(2) is symmetric by $U\mapsto-U$. The conditional factor is $e^{6\beta X}$. Balancing gives exactly $a=-6\beta$ for every $T$, removing all coupling dependence. The same cancellation occurs with a U(1) cosine. ARGUED, failed as a standalone gap mechanism. The overlap sum could still budget an independently proved multiscale error.
