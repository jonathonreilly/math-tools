import Std

namespace Affinity

-- l is the leading eigenvalue, d the remaining square mass.
-- q = c/b.  The right side of the second premise below is the
-- contribution from the nonleading part to l*b - c.
theorem fourth_loss (l q b d : Rat)
    (hl : 0 < l) (hq : 0 ≤ q) (hql : q ≤ l)
    (hb : l^4 ≤ b) (ht : b*(l-q) ≤ l*d^2) :
    l^4 - q^4 ≤ 4*d^2 := by
  have h0 := Rat.le_of_lt hl
  have hd : 0 ≤ l-q := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hb hd
  have h2 := Rat.le_trans h1 ht
  have h3 : l^3*(l-q) ≤ d^2 := by
    apply Rat.le_of_mul_le_mul_left _ hl
    grind
  have x : 0 ≤ (l-q)^2 := Rat.pow_nonneg hd
  have y : 0 ≤ 3*l^2 + 2*l*q + q^2 := by
    have h4 := Rat.mul_nonneg h0 hq
    have h5 : 0 ≤ l^2 := Rat.pow_nonneg h0
    have h6 : 0 ≤ q^2 := Rat.pow_nonneg hq
    grind
  have h7 := Rat.mul_nonneg x y
  grind

theorem quadratic (l q b d R : Rat)
    (hl : 0 < l) (hq : 0 ≤ q) (hql : q ≤ l)
    (hb : l^4 ≤ b) (ht : b*(l-q) ≤ l*d^2)
    (hd : 0 ≤ d) (hdef : d ≤ 1-R)
    (hr : R ≤ l^4 + d^2) :
    1-q^4 ≤ (1-R) + 5*(1-R)^2 := by
  have h1 := fourth_loss l q b d hl hq hql hb ht
  have h2 := Rat.mul_le_mul_of_nonneg_left hdef hd
  have h3 := Rat.mul_le_mul_of_nonneg_right hdef (Rat.le_trans hd hdef)
  grind

-- Sharp two-atom comparator for k = 2.  t is any tail eigenvalue.
theorem tail_term (t s f : Rat) (ht : 0 ≤ t) (hs : t ≤ s)
    (hf : 3*s ≤ 2*f) :
    t^2*(f-t) ≤ s^2*(f-s) := by
  have x := Rat.mul_nonneg (show 0 ≤ 2*f-3*s by grind) (show 0 ≤ s+t by grind)
  have y := Rat.mul_nonneg (show 0 ≤ s-t by grind) (show 0 ≤ s+2*t by grind)
  have z := Rat.mul_nonneg (show 0 ≤ s-t by grind)
    (show 0 ≤ f*(s+t)-(s^2+s*t+t^2) by grind)
  grind

-- w is the trial state's top spectral weight. The premise ht
-- uses the integrated tail_term bound.
theorem compare (l s w f b q : Rat)
    (hw : l^2 ≤ w) (hs0 : 0 ≤ s) (hl : f ≤ l) (hs : s ≤ f) (hb : 0 < b)
    (hm : l^2+s^2 = 1)
    (hf : f*(l^4+s^4) = l^5+s^5)
    (ht : b*(q-f) ≥ w*l^2*(l-f)-(1-w)*s^2*(f-s)) : f ≤ q := by
  have a : 0 ≤ l^2 := Rat.pow_nonneg (Rat.le_trans hs0 (Rat.le_trans hs hl))
  have c : 0 ≤ s^2 := Rat.pow_nonneg hs0
  have a1 := Rat.mul_nonneg a (show 0 ≤ l-f by grind)
  have c1 := Rat.mul_nonneg c (show 0 ≤ f-s by grind)
  have a2 := Rat.mul_le_mul_of_nonneg_right hw a1
  have c2 := Rat.mul_le_mul_of_nonneg_right (show 1-w ≤ s^2 by grind) c1
  apply Rat.le_of_mul_le_mul_left _ hb
  grind

-- A sufficient additive test on the four axes uses sum w U ≤ 9/1000.
-- x is a log cost bounded below by the true loss and above by 7/1000.
theorem one_axis (x L U : Rat) (h0 : 0 ≤ L) (h1 : L ≤ x)
    (h2 : 1000*x ≤ 7) (h3 : U ≤ L+5*L^2) : 200*U ≤ 207*x := by
  have h := Rat.mul_le_mul_of_nonneg_left (show 1000*L ≤ 7 by grind) h0
  grind

theorem after_doubling (a b c d A B C D : Rat)
    (ha : 200*A ≤ 207*a) (hb : 200*B ≤ 207*b)
    (hc : 200*C ≤ 207*c) (hd : 200*D ≤ 207*d)
    (h : 1000*(8*a+4*b+2*c+d) ≤ 7) :
    1000*(8*A+4*B+2*C+D) ≤ 9 := by grind

theorem direct (U x : Rat) (h0 : 0 ≤ x) (hu : 1000*U ≤ 9)
    (h : x*(1-U) ≤ U) : 991*x ≤ 1000*U := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hu h0
  grind

theorem before_doubling (a b c d A B C D : Rat)
    (ha : 991*a ≤ 1000*A) (hb : 991*b ≤ 1000*B)
    (hc : 991*c ≤ 1000*C) (hd : 991*d ≤ 1000*D)
    (h : 1000*(8*A+4*B+2*C+D) ≤ 9) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by grind
end Affinity

#print axioms Affinity.quadratic
#print axioms Affinity.tail_term
#print axioms Affinity.compare
#print axioms Affinity.one_axis
#print axioms Affinity.after_doubling
#print axioms Affinity.direct
#print axioms Affinity.before_doubling

namespace Affinity

-- A tail entry records an eigenvalue and the squared trial coefficient.
abbrev Tail := List (Rat × Rat)

def Good (l : Rat) (xs : Tail) : Prop :=
  ∀ e ∈ xs, 0 ≤ e.1 ∧ e.1 ≤ l ∧ 0 ≤ e.2

def weight : Tail → Rat
  | [] => 0
  | (_,v) :: xs => v + weight xs

def squares : Tail → Rat
  | [] => 0
  | (a,_) :: xs => a^2 + squares xs

def trace4 : Tail → Rat
  | [] => 0
  | (a,_) :: xs => a^4 + trace4 xs

def moment (k : Nat) : Tail → Rat
  | [] => 0
  | (a,v) :: xs => v*a^k + moment k xs

theorem square_mono (a b : Rat) (ha : 0 ≤ a) (hab : a ≤ b) : a^2 ≤ b^2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hab ha
  have h2 := Rat.mul_le_mul_of_nonneg_right hab (Rat.le_trans ha hab)
  grind

theorem tail_bounds (l : Rat) (xs : Tail) (h : Good l xs) :
    0 ≤ weight xs ∧ 0 ≤ squares xs ∧ 0 ≤ trace4 xs ∧
    trace4 xs ≤ (squares xs)^2 ∧ trace4 xs ≤ l^2 * squares xs ∧
    0 ≤ moment 2 xs ∧ moment 2 xs ≤ weight xs * squares xs ∧
    0 ≤ moment 3 xs ∧ moment 3 xs ≤ l * moment 2 xs := by
  induction xs with
  | nil => simp [weight, squares, trace4, moment] <;> grind
  | cons e xs ih =>
    obtain ⟨a,v⟩ := e
    obtain ⟨ha,hal,hv⟩ := h (a,v) (by simp)
    change 0 ≤ a at ha
    change a ≤ l at hal
    change 0 ≤ v at hv
    have hg : Good l xs := fun e he => h e (List.mem_cons_of_mem _ he)
    obtain ⟨hw,hs,hf,hfs,hfl,h2,h2u,h3,h3u⟩ := ih hg
    have a2 : 0 ≤ a^2 := Rat.pow_nonneg ha
    have a4 : 0 ≤ a^4 := Rat.pow_nonneg ha
    have f1 := Rat.mul_nonneg a2 hs
    have f2 := Rat.mul_le_mul_of_nonneg_left (square_mono a l ha hal) a2
    have b1 := Rat.mul_nonneg hv a2
    have b2 := Rat.mul_nonneg hv hs
    have b3 := Rat.mul_nonneg hw a2
    have c1 := Rat.mul_nonneg hv (show 0 ≤ a^3 from Rat.pow_nonneg ha)
    have c2 := Rat.mul_le_mul_of_nonneg_right hal b1
    simp only [weight, squares, trace4, moment]
    grind

theorem finite_spectrum (l w q : Rat) (xs : Tail) (hg : Good l xs)
    (hl : 0 < l) (hw : l^2 ≤ w)
    (hn : l^2 + squares xs = 1) (hv : w + weight xs = 1)
    (hq : q * (w*l^2 + moment 2 xs) = w*l^3 + moment 3 xs) :
    1-(l^4+trace4 xs) ≤ 1-q^4 ∧
    1-q^4 ≤ 1-(l^4+trace4 xs) + 5*(1-(l^4+trace4 xs))^2 := by
  obtain ⟨ht,hs,hf,hfs,hfl,h2,h2u,h3,h3u⟩ := tail_bounds l xs hg
  have hl0 := Rat.le_of_lt hl
  have hl2 : 0 ≤ l^2 := Rat.pow_nonneg hl0
  have hl4 : 0 < l^4 := Rat.pow_pos hl
  have hbase := Rat.mul_le_mul_of_nonneg_right hw hl2
  have hb : l^4 ≤ w*l^2 + moment 2 xs := by grind
  have hbpos : 0 < w*l^2 + moment 2 xs := by grind
  have hc := Rat.mul_nonneg (Rat.le_trans hl2 hw) (show 0 ≤ l^3 from Rat.pow_nonneg hl0)
  have hq0 : 0 ≤ q := by
    apply Rat.le_of_mul_le_mul_right _ hbpos
    grind
  have hql : q ≤ l := by
    apply Rat.le_of_mul_le_mul_right _ hbpos
    grind
  have hm := Rat.mul_le_mul_of_nonneg_right (show weight xs ≤ squares xs by grind) hs
  have htn : moment 2 xs ≤ (squares xs)^2 := by grind
  have ht1 := Rat.mul_le_mul_of_nonneg_left htn hl0
  have ht2 : (w*l^2 + moment 2 xs)*(l-q) ≤ l*(squares xs)^2 := by grind
  have hn2 := congrArg (fun x : Rat => l^2*x) hn
  have hdef : squares xs ≤ 1-(l^4+trace4 xs) := by grind
  constructor
  · have h4 := square_mono (q^2) (l^2) (Rat.pow_nonneg hq0) (square_mono q l hq0 hql)
    grind
  · exact quadratic l q (w*l^2+moment 2 xs) (squares xs) (l^4+trace4 xs)
      hl hq0 hql hb ht2 hs hdef (by grind)
end Affinity

#print axioms Affinity.finite_spectrum
