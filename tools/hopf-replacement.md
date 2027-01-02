---
name: Replacing an elliptic curve using contracting normal coordinates
does: Trade a flat elliptic normal bundle for a Hopf divisor without changing the complex complement.
use_when: Only a smooth tubular neighborhood is available and nonlinear coordinate errors must vanish across a new divisor.
kind: construction
field: Complex threefolds
status: proved
checked: Codex checked triangular twisting, loss of derivatives and the relative homology cancellation. Integrability and classification inputs remain cited.
source: https://arxiv.org/pdf/2612.35660v1 Theorem 4.2, Proposition 4.4, Proposition 5.1, §6 and Appendix A
found: 2026-12-26
---

## Statement

PROVED. For a smooth elliptic curve $E$ in a compact complex threefold $V$ with flat holomorphic normal bundle (a holomorphic connection suffices), every $N_1,N_2\in\mathbb Z_{\ge0}$ gives a compact complex threefold $X$ with a smooth linear Hopf surface $H$ and $X\setminus H\simeq V\setminus E$ biholomorphically. With the normal presentation fixed as below the resulting divisors are pairwise non-biholomorphic. Plurigenera are preserved and every pluricanonical section of positive degree vanishes on $H$.

Write $E=\mathbb C^*/\rho^\mathbb Z$, $|\rho|>1$, and present the normal bundle by $(z,t)\sim(Rz,\rho t)$. To do this with periods $2\pi i,\ell$ and commuting monodromies $A_1,A_2$, choose $e^{2\pi i P}=A_1$ commuting with $A_2$ by functional calculus, set $t=e^\eta,z=e^{-\eta P}v$, $R=e^{-\ell P}A_2$. Twist by integral powers of $t$ on eigenlines or together on a Jordan block. Arrange $R$ upper triangular with $|\rho|^{-8}<|\lambda_2|\le|\lambda_1|<|\rho|^{-6}$. Set $a=N_1+N_2,b=N_1+2N_2$, $B(t)=\operatorname{diag}(t^a,t^b)$, $z=B(t)s$. Remove $s=0$, add $t=0$ and identify
$$(s,t)\sim(B(\rho t)^{-1}RB(t)s,\rho t).$$
The upper off-diagonal extends with power $b-a$. The new divisor is the punctured plane $\mathbb C^2\setminus\{0\}$ modulo the contracting matrix at zero.

## Why it works

PROVED. Glue a small normal disc boundary by a smooth tubular map inducing identity on the normal bundle. On $1\le|\rho^jt|\le|\rho|$ put $r=|\rho|^{-j}$ and use $(\zeta,\tau)=(B(\rho^jt)s,\rho^jt)$. Normal rescaling is the constant $L=R^jB(\rho^{-j})$. In adapted holomorphic target coordinates the tubular map has errors $O(|z|^2)$ normal and $O(|z|)$ tangential.

CHECKED. Through three derivatives in the annular chart, the inverse-rescaled normal error costs $\|L^{-1}\|\|L\|^2=O(r^{4+2a-b})$, the tangential error $O(r^{6+a})$. Since $a\le b\le2a$, both are $O(r^4)$. Returning to $t$ loses one power for the complex structure and one per derivative. Thus $D^k(J-J_0)=O(|t|^{3-k})$, $0\le k\le2$. Extension by zero of the difference is $C^2$, the Nijenhuis tensor vanishes by continuity and the CITED Newlander–Nirenberg theorem applies. Hartogs extends pluriforms back across $E$. The forward complex Jacobian factor $\rho^j(\det R)^jt^{a+b}$ tends to zero, forcing vanishing. A lifted divisor isomorphism extends at the origin and conjugates contractions, recovering both twists from ordered moduli.

## Limits

ARGUED. Flatness, simple first normal jet and the two twist inequalities have distinct roles. There is no holomorphic blow-down asserted. The choice of elliptic period determines which cycle the new meridian kills.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. A real gauge slice alone supplies neither a flat holomorphic normal bundle nor contracting deck transformations.
- Complex structures on the six-sphere (2026-12-26). PROVED application in §6. For [the suspension](nodal-suspension.md) over simply connected $S$ with a fixed point outside $C$, normalize $\phi$ there to one. Choose angular coordinate $\exp(2\pi i\log x/\log u)$ so the meridian tracks $x=u^\theta$ and kills the deck generator. With $\Lambda=H_2(S;\mathbb Z)$ and $\Gamma=(G^{-1})_*$, relative gluing subtracts the two boundary maps, giving $(1-\Gamma,0):\Lambda\to\Lambda\oplus\mathbb Z$ since their fiber windings agree. The common complement identifies $H_2(V,E)$ with $H_2(X,H)$. CHECKED that $H_2(H)=0$, $H_1(H)=\mathbb Z$ and simple connectivity then cancel the extra free summand, leaving $\operatorname{coker}(1-\Gamma)$. Euler characteristic is $2-2g(C)$ by the nodal fiber contribution. These numerical conclusions alone do not prove the complex structure exists.
