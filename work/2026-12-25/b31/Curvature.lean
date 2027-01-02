import Init
namespace Flow

-- Integer coordinate identities, homogeneous after clearing scales.
structure Vec where
  x : Int
  y : Int
  z : Int

def cross (a b : Vec) : Vec :=
  ⟨a.y*b.z-a.z*b.y, a.z*b.x-a.x*b.z, a.x*b.y-a.y*b.x⟩
def dot (a b : Vec) := a.x*b.x+a.y*b.y+a.z*b.z
def dx (s : Int) (h u : Vec) : Vec :=
  let w := cross u h
  ⟨s*u.x+w.x,s*u.y+w.y,s*u.z+w.z⟩
def term (s : Int) (h j g u : Vec) :=
  dot (cross (cross (dx s h u) u) j) g

theorem curvature (s : Int) (h j g : Vec) :
    term s h j g ⟨1,0,0⟩ + term s h j g ⟨0,1,0⟩ +
    term s h j g ⟨0,0,1⟩ = 2*dot (cross h j) g := by
  simp [term,dot,cross,dx]
  grind

-- The Fourier tail estimate 8 / d^4 ≤ 1 / (d-1) - 1/d.
theorem spin (d : Nat) (h : 2 ≤ d) : 8*(d-1) ≤ d^3 := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le h
  subst d
  have e : (2+k)^3 = 8+12*k+6*k^2+k^3 := by grind
  omega

-- For a scaled total mass N the mean of the squared cross product is 3/8.
-- A denotes accepted mass at threshold 1/16.
theorem accepted (N A : Nat) (h : 6*N ≤ 16*A+(N-A)) (hle : A ≤ N) :
    N ≤ 3*A := by omega

-- All quantities are multiplied by a common denominator.
-- l = 1-affinity, w = 1-affinity^2, M is the sum of projected norms squared.
theorem contrast (l w M G D : Nat) (hw : l ≤ w) (hw' : w ≤ 2*l)
    (hm : M ≤ 2*w) (hg : G + 2*M = 8*w)
    (lo : 49*G ≤ 192*D) (hi : 64*D ≤ 81*G) :
    49*l ≤ 48*D ∧ 4*D ≤ 81*l := by omega

#print axioms curvature
#print axioms spin
#print axioms accepted
#print axioms contrast
end Flow
