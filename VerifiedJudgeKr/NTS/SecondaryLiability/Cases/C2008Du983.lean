import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2008-09-11 선고 2008두983 (제2차납세의무자지정및관세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-09-11_2008두983.md` (sha256 `1865a80f41898e15…`).
문장 대장: `docs/nts39/ledger/2008두983.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2008Du983

namespace I1

/-!
## 쟁점 2008두983-1 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s36] 원문: "법 제39조 제2항 소정의 과점주주에 해당한다고 판단하였는바, 위 법리와 관계 법령 및 기록에 비추어 살펴보면, 위와 같은 원심의 판단은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 국세기본법(2006. 4. 28. 법률 제7930호로 개정되기 전의 것) 제39조 제1항 제2호," -/
  f1 : w.lawBefore = some 7930
  /-- [s32] 원문: "소외 4 주식회사의 주주이자" -/
  f2 : w.role = .shareholder
  /-- [s37] 원문: "자신의 주식보유비율(17/100)" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → h.bp = 1700

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "그들의 보유주식(100분의 68)이 발행주식총수의 100분의 51 이상에 해당하므로" -/
  a1 : ∃ s a b : Nat, s + a + b = 6800 ∧ [({ rel := .self, bp := s } : Holder), { rel := .paternalBlood 3, bp := a }, { rel := .blood 1, bp := b }].Sublist w.holders

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : EligibleRole w ∧ Majority w := by
  obtain ⟨s, a, b, hsum, hsub⟩ := ha.a1
  have hY : Y1999 w := by simp [Y1999, hf.f1]
  have hO : OldRel w := Or.inr (Or.inr hY)
  have hOwn : OwnMajority w := by
    refine ⟨_, hsub, ⟨_, List.mem_cons_self _ _, rfl⟩, ?_, ?_⟩
    · intro x hx
      simp at hx
      rcases hx with rfl | rfl | rfl
      · exact ⟨rfl, trivial⟩
      · exact ⟨rfl, Or.inl ⟨hO, by decide⟩⟩
      · exact ⟨rfl, Or.inl ⟨hO, by decide⟩⟩
    · refine Or.inl ⟨by simp [Thr51, hf.f1], ?_⟩
      simp only [bpSum]
      omega
  exact ⟨Or.inl hf.f2, majority_of_own w hOwn⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7930
    role := .shareholder
    holders := [{ rel := .self, bp := 1700 }, { rel := .paternalBlood 3, bp := 2600 }, { rel := .blood 1, bp := 2500 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨⟨1700, 2600, 2500, by decide, List.Sublist.refl _⟩⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두983-2 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s81] 원문: "법 제39조 제1항 제2호 (가)목 소정의 제2차 납세의무를 지는 과점주주에 해당한다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: exercise_status, joint_exercise
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 국세기본법(2006. 4. 28. 법률 제7930호로 개정되기 전의 것) 제39조 제1항 제2호," -/
  f1 : w.lawBefore = some 7930
  /-- [s32] 원문: "소외 4 주식회사의 주주이자" -/
  f2 : w.role = .shareholder
  /-- [s37] 원문: "자신의 주식보유비율(17/100)" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → h.bp = 1700
  /-- [s74] 원문: "원고 명의의 인장이 각 날인되어 있음을 알 수 있는바" -/
  f4 : Act.meeting ∈ w.acts
  /-- [s68] 원문: "소외 2는 각 이사로 각 등재되어 있으며" -/
  f5 : Act.officer ∈ w.acts
  /-- [s69] 원문: "2003년 720만 원을 급여 형식으로 지급받는 외에" -/
  f6 : Act.paid ∈ w.acts

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "그들의 보유주식(100분의 68)이 발행주식총수의 100분의 51 이상에 해당하므로" -/
  a1 : ∃ s a b : Nat, s + a + b = 6800 ∧ [({ rel := .self, bp := s } : Holder), { rel := .paternalBlood 3, bp := a }, { rel := .blood 1, bp := b }].Sublist w.holders

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Obligor39 w := by
  obtain ⟨s, a, b, hsum, hsub⟩ := ha.a1
  have hY : Y1999 w := by simp [Y1999, hf.f1]
  have hO : OldRel w := Or.inr (Or.inr hY)
  have hOwn : OwnMajority w := by
    refine ⟨_, hsub, ⟨_, List.mem_cons_self _ _, rfl⟩, ?_, ?_⟩
    · intro x hx
      simp at hx
      rcases hx with rfl | rfl | rfl
      · exact ⟨rfl, trivial⟩
      · exact ⟨rfl, Or.inl ⟨hO, by decide⟩⟩
      · exact ⟨rfl, Or.inl ⟨hO, by decide⟩⟩
    · refine Or.inl ⟨by simp [Thr51, hf.f1], ?_⟩
      simp only [bpSum]
      omega
  exact .exerciseShown1999 hY ⟨Or.inl hf.f2, majority_of_own w hOwn⟩ ⟨hOwn, hf.f5, Or.inl hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7930
    role := .shareholder
    holders := [{ rel := .self, bp := 1700 }, { rel := .paternalBlood 3, bp := 2600 }, { rel := .blood 1, bp := 2500 }]
    acts := [.meeting, .officer, .paid] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨⟨1700, 2600, 2500, by decide, List.Sublist.refl _⟩⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C2008Du983
