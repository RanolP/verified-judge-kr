import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2017-12-13 선고 2015두52296 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-13_2015두52296.md` (sha256 `962380f1989be427…`).
문장 대장: `docs/acq7/ledger/2015두52296.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2015Du52296

namespace I1

/-!
## 쟁점 2015두52296-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s11] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 실질과세원칙에 관한 법리를 오해한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지" -/
  f1 : w.subject = .property
  /-- [s10] 원문: "원고를 비롯한 상속인들이 이 사건 토지의 소유권을 상속하였다" -/
  f2 : w.cause = .inheritance

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "소외인이 이 사건 토지의 완전한 소유권을 취득하였고" -/
  a1 : w.decedentOwned ∧ w.decedentNominee ≠ some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Acquired w := by
  simp only [Acquired, hf.f2]
  exact Or.inr ⟨ha.a1.1, fun h => ha.a1.2 h.1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .inheritance
    decedentOwned := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2015두52296-3 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s20] 원문: "명의수탁자의 취득세 납세의무에 관한 법리를 오해한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "위 유치원 건물" -/
  f1 : w.subject = .property
  /-- [s19] 원문: "원고가 소외인의 상속인" -/
  f2 : w.cause = .inheritance
  /-- [s19] 원문: "상속등기를 마치지도 아니하였으므로" -/
  f3 : ¬ w.registeredOwn
  /-- [s19] 원문: "○○○교회가 소외인에게 위 유치원 건물에 관한 소유권보존등기 명의를 신탁하였다" -/
  f4 : w.decedentNominee = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "부동산 실권리자명의 등기에 관한 법률에 따라" -/
  a1 : w.registryActApplies = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable w := by
  intro h
  simp only [Liable, hf.f1] at h
  have hq := h.2.1
  simp only [Acquired, hf.f2] at hq
  rcases hq with hq | hq
  · exact hf.f3 hq.1
  · exact hq.2 ⟨hf.f4, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .inheritance
    decedentNominee := some true
    registryActApplies := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.Acquisition.Cases.C2015Du52296
