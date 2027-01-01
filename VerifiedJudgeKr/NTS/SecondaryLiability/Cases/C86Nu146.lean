import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1986-07-22 선고 86누146 (제2차납세의무자납부고지취소)

원문: precedent-kr `세무/대법원/대법원_1986-07-22_86누146.md` (sha256 `c84d5652b84e3545…`).
문장 대장: `docs/nts39/ledger/86누146.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu146

namespace I1

/-!
## 쟁점 86누146-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s20] 원문: "원고들중 어느 누구도 다른 유한책임사원과 친족 기타 특수관계에 있는 자들로서 그들의 출자합산액이 출자총액의 100분의 51이 넘어서는 과점주주에 해당한다고 볼 수 없다고 판시하고 있다"

이 판결이 스스로 세운 법리로 증명함: limited_partner_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고들은 각 소외 합자회사 동산백화점에 각 20퍼센트씩 출자한 유한책임사원으로서" -/
  f1 : w.role = .limitedPartner
  /-- [s19] 원문: "원고들은 각 소외 합자회사 동산백화점에 각 20퍼센트씩 출자한 유한책임사원으로서" -/
  f2 : w.holders = [{ rel := .self, bp := 2000 }, { rel := .other, bp := 2000 }, { rel := .other, bp := 2000 }]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "유한책임사원들인 원고들 상호간에는 원고 이종태와 원고 김수웅 사이에만 위와 같은 특수관계가 있을 뿐 원고 박종홍과 다른 원고들 사이에는 그러한 특수관계가 없으므로" -/
  a1 : ∀ hs : List Holder, hs.Sublist w.holders → (∀ h, h ∈ hs → h.rel = .self ∨ w.specialRel h) → hs.length ≤ 2

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) ?_
  intro ⟨hs, hsub, _, hall, ht⟩
  have hmem : ∀ h, h ∈ hs → (h.rel = .self ∨ h.rel = .other) ∧ h.bp = 2000 := by
    intro h hh
    have hm := hsub.subset hh
    simp [hf.f2] at hm
    rcases hm with e | e <;> simp [e]
  have hlen : hs.length ≤ 2 := ha.a1 hs hsub (fun h hh => by
    rcases (hall h hh).2 with r | r | ⟨p, q, hp, _⟩
    · rcases (hmem h hh).1 with e | e
      · exact Or.inl e
      · rw [e] at r; exact absurd r (by simp [RelOk])
    · exact Or.inr r.2
    · rcases (hmem h hh).1 with e | e <;> rw [e] at hp <;> cases hp)
  have key : ∀ l : List Holder, (∀ h, h ∈ l → h.bp = 2000) → bpSum l = 2000 * l.length := by
    intro l
    induction l with
    | nil => intro _; simp [bpSum]
    | cons a t ih =>
      intro hl
      have h1 := hl a (by simp)
      have h2 := ih (fun h hh => hl h (by simp [hh]))
      simp [bpSum, h1, h2]
      omega
  have hsum := key hs (fun h hh => (hmem h hh).2)
  rcases ht with ⟨_, h⟩ | ⟨_, h⟩ <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .limitedPartner
    holders := [{ rel := .self, bp := 2000 }, { rel := .other, bp := 2000 }, { rel := .other, bp := 2000 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩
  · simp [model, World.base]
  · simp [model, World.base]
  · intro hs hsub hall
    have hl := hsub.length_le
    rcases Nat.lt_or_ge hs.length 3 with h | h
    · omega
    · have e := hsub.eq_of_length_le (by simpa [model, World.base] using h)
      subst e
      simp [model, World.base] at hall

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C86Nu146
