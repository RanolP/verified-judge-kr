import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1999-05-14 선고 98두11786 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-05-14_98두11786.md` (sha256 `cfecfc50b95ba9ae…`).
문장 대장: `docs/metro13/ledger/98두11786.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C98Du11786

namespace I1

/-!
## 쟁점 98두11786-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s8] 원문: "이는 사실상 본점을 이전한 경우에 해당한다고 할 수 없고, 따라서 이 사건 부동산등기는 등록세 중과요건을 결하게 되는 경우에 해당한다고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호 소정의 대도시 내에서의 지점 설치에 따른 부동산등기로 보아 등록세를 중과한 사실" -/
  f1 : w.lawBefore = some 5615
  /-- [m1] 원문: "구 지방세법시행령(1998. 7. 16. 대통령령 제15835호 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 15835
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s7] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호 소정의 대도시 내에서의 지점 설치에 따른 부동산등기로 보아 등록세를 중과한 사실" -/
  f4 : w.basis = .metroCorp
  /-- [s7] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호 소정의 대도시 내에서의 지점 설치에 따른 부동산등기로 보아 등록세를 중과한 사실" -/
  f5 : w.tax = .registration
  /-- [s7] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호 소정의 대도시 내에서의 지점 설치에 따른 부동산등기로 보아 등록세를 중과한 사실" -/
  f6 : w.eventKind = .branch
  /-- [s7] 원문: "역시 대도시 지역 내에 있는 이 사건 부동산을 취득하여" -/
  f7 : w.propPlace = some .capital
  /-- [s7] 원문: "1995. 10. 10. 이 사건 부동산 소재지에 지점 설치등기를 경료하고" -/
  f8 : w.eventPlace = some .capital
  /-- [s7] 원문: "1995. 10. 25. 이 사건 부동산에 관하여 소유권이전등기를 경료하는 한편" -/
  f9 : w.regDate = some 19951025
  /-- [s7] 원문: "1996. 1. 13. 그 지점을 사업장으로 한 관광호텔업 사업자등록을 한 사실" -/
  f10 : w.branchRegistered = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "지점 설치를 한 이 사건 부동산에 비로소 인적·물적 영업설비를 갖추었다는 것이므로" -/
  a1 : w.branchSubstance
  /-- [s8] 원문: "이는 사실상 본점을 이전한 경우에 해당한다고 할 수 없고" -/
  a2 : w.branchIsMovedHq = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : TriggerMet w := by
  simp only [TriggerMet, hf.f6]
  refine ⟨⟨.capital, hf.f8, Or.inr ⟨?_, Or.inl ⟨19951025, ?_, by decide⟩⟩⟩, ⟨ha.a1, Or.inl hf.f10⟩, by simp [MovedHqWithinMetro, ha.a2]⟩
  · simp [decreeHas, hf.f2]
  · simp [taxDate, hf.f5, hf.f9]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5615
    decreeBefore := some 15835
    eventKind := .branch
    propPlace := some .capital
    eventPlace := some .capital
    regDate := some 19951025
    branchRegistered := some true
    branchSubstance := True
    branchIsMovedHq := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C98Du11786
