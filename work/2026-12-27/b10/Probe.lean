import Init
open Std Lean.Grind

/- Scalar part of the two probe tests. No spectral or lattice hypotheses are
   silently built in. All sums below are on paired normalized tail values. -/
namespace Probe
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

theorem entry (x y q : K) (hx : 0 ≤ x) (hy : 0 ≤ y) (h : x ≤ y + q) :
    x*x ≤ y*(y+q) + q*x := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right h hx
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left h hy
  grind

def total (f : K × K → K) : List (K × K) → K
  | [] => 0
  | p :: ps => f p + total f ps

theorem tail (q : K) (ps : List (K × K))
    (h : ∀ p ∈ ps, 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 ≤ p.2 + q) :
    total (fun p => p.1*p.1) ps ≤
    total (fun p => p.2*(p.2+q)) ps + q*total (fun p => p.1) ps := by
  induction ps with
  | nil => simp [total]; grind
  | cons a l ih =>
    have ha := h a (by simp)
    have he := entry a.1 a.2 q ha.1 ha.2.1 ha.2.2
    have hi := ih (fun p hp => h p (List.mem_cons_of_mem _ hp))
    simp only [total]
    grind

/- X² = 1 + normalized tail, Y² = 1 + target.
   v controls the fitted tail, d the linear coefficient, q the subtraction.
   The original test takes q = 0. -/
theorem absorb (X Y v d q : K) (hy : 0 < Y) (hv : 0 ≤ v) (hq : q ≤ 1)
    (residual : X*X - 1 ≤ v + d*X - q)
    (test : v + d*Y - q ≤ Y*Y - 1) : X ≤ Y := by
  have hd : d ≤ Y := by
    apply Classical.byContradiction
    intro hn
    have hpos : 0 < d - Y := by grind
    have := OrderedRing.mul_pos hpos hy
    grind
  apply Classical.byContradiction
  intro hn
  have hp : 0 < X - Y := by grind
  have hs : 0 < X + Y - d := by grind
  have := OrderedRing.mul_pos hp hs
  grind

theorem certificate (X Y v d q : K) (ps : List (K × K))
    (hy : 0 < Y) (hv : 0 ≤ v) (hq : q ≤ 1)
    (dom : ∀ p ∈ ps, 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 ≤ p.2 + q)
    (mass : X*X - 1 = total (fun p => p.1*p.1) ps)
    (fit : total (fun p => p.2*(p.2+q)) ps ≤ v)
    (shorter : q * total (fun p => p.1) ps ≤ d*X - q)
    (test : v + d*Y - q ≤ Y*Y - 1) : X ≤ Y := by
  have ht := tail q ps dom
  apply absorb X Y v d q hy hv hq _ test
  grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem telescope (a b c d e : K) :
    16*a-e = 8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) := by
  grind

theorem budget (a b c d e : K)
    (h0 : 1500*(2*a-b) ≤ 1) (h1 : 1500*(2*b-c) ≤ 1)
    (h2 : 1500*(2*c-d) ≤ 1) (h3 : 1500*(2*d-e) ≤ 1) :
    100*(16*a-e) ≤ 1 := by
  grind

/- Integers for an unnormalised tent of radius n. On increasing
   the radius one adds the two new slopes and two consecutive squares. -/
def tentEnergy : Nat → Nat
  | 0 => 0
  | n+1 => tentEnergy n + n*n + (n+1)*(n+1)

def tentChange : Nat → Nat
  | 0 => 0
  | n+1 => tentChange n + 2

theorem tent (n : Nat) :
    3 * tentEnergy n = n * (2*n*n+1) ∧ tentChange n = 2*n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [tentEnergy, tentChange]
    grind

/- D times the global quadratic form is the sum of the translated
   local forms plus an error. The integral estimate is a hypothesis. -/
theorem localize (D E k localCap normSq globalForm localSum : K)
    (hd : 0 < D)
    (compressed : localSum ≤ D*localCap*normSq)
    (error : 2*(D*globalForm-localSum) ≤ k*E*normSq)
    (margin : 2*D*localCap*normSq + k*E*normSq ≤ 2*D*normSq) :
    globalForm ≤ normSq := by
  apply Classical.byContradiction
  intro hn
  have h : 0 < globalForm - normSq := by grind
  have := OrderedRing.mul_pos hd h
  grind

/- Scalar majorants for the many-dimensional example, N ≥ 1000.
   k ≤ 1/2000, R = 2, fit eigenvalue ≥ 2, total trace ≤ 2502/1000,
   squared trace norm ≥ 4. These matrix estimates are hand inputs. -/
theorem separation :
    let t : Rat := 1/1000
    let h : Rat := 1/3000
    let q : Rat := 7/12000
    (2+t ≤ 2*2) ∧ (h < 1/2) ∧
    (2+t+t+1/2)*(2+t+t+1/2) ≤ 2*4 ∧
    t + (1/2000)*3/(2*2*2+1) ≤ 2*q ∧
    (2:Rat) ≤ (3/2)*(3/2) ∧
    1+h ≤ (1+t)*(1+t) ∧
    q*((3/2)*(1+t)-1) < h := by
  decide +kernel

/- A direct full-phase test: a compression and a complementary space.
   a = q-b > 0, u = q||x||² - <x,Dx>, v = ||y||², and
   w bounds the absolute off-diagonal bilinear term. -/
theorem cross (a u v w : K) (ha : 0 < a) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (leak : w*w ≤ a*u*v) : 2*w ≤ u + a*v := by
  have hav := OrderedRing.mul_nonneg (show 0 ≤ a by grind) hv
  have hs := OrderedRing.sq_nonneg (a := u-a*v)
  apply Classical.byContradiction
  intro hn
  have h1 : 0 < 2*w - (u+a*v) := by grind
  have h2 : 0 < 2*w + (u+a*v) := by grind
  have := OrderedRing.mul_pos h1 h2
  grind

#print axioms tent
#print axioms localize
#print axioms cross
#print axioms entry
#print axioms tail
#print axioms absorb
#print axioms certificate
#print axioms telescope
#print axioms budget
#print axioms separation
end Probe
