import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2007-08-24 선고 2005두13469 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-08-24_2005두13469.md` (sha256 `a19adea54325ad43…`).
문장 대장: `docs/metro13/ledger/2005두13469.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2005Du13469

namespace I1

/-!
## 쟁점 2005두13469-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "위와 같은 원심의 사실인정 및 판단은 정당하고"

**미증명** (no_facts): 이 사건 부동산과 지점의 소재지를 말한 인정사실 구절이 없다(소재지는 당사자 표시의 피고 이름으로만 짐작된다. '대도시 내에서의 지점설치'는 결론 문장의 일부다). 지점 설치일도 없고(사업자등록일 2001. 8. 29.만 있다), 그 등기가 지점 설치와 관련하여 취득한 것이라는 판단 구절도 결론 문장 밖에는 없다. 그래서 `TriggerMet w`의 소재지 요건, `PropOk w`, `BeforeScope w`를 끌어낼 수 없다. 법원이 실제로 다툰 지점 요건(`BranchOk w`)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2001. 12. 29. 법률 제6549호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 6549
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s9] 원문: "구 지방세법 제138조 제1항 제3호 소정의 대도시 내에서의 지점설치에 따른 부동산등기에 해당한다고 보아 등록세를 중과세한 이 사건 처분" -/
  f4 : w.basis = .metroCorp
  /-- [s9] 원문: "구 지방세법 제138조 제1항 제3호 소정의 대도시 내에서의 지점설치에 따른 부동산등기에 해당한다고 보아 등록세를 중과세한 이 사건 처분" -/
  f5 : w.tax = .registration
  /-- [s9] 원문: "구 지방세법 제138조 제1항 제3호 소정의 대도시 내에서의 지점설치에 따른 부동산등기에 해당한다고 보아 등록세를 중과세한 이 사건 처분" -/
  f6 : w.eventKind = .branch
  /-- [s9] 원문: "원고가 2001. 8. 7. 이 사건 부동산을 취득하여 소유권이전등기를 경료한 후" -/
  f7 : w.regDate = some 20010807
  /-- [s9] 원문: "원고가 2001. 8. 7. 이 사건 부동산을 취득하여 소유권이전등기를 경료한 후" -/
  f8 : w.acqDate = some 20010807
  /-- [s9] 원문: "같은 달 29. 이 사건 부동산 소재지를 사업장 소재지로 한 원고지점 명의의 사업자등록을 마치고" -/
  f9 : w.branchRegistered = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고의 지휘·감독하에 원고의 부동산 임대사업과 관련된 업무를 수행하는 등 실질적으로는 원고의 지점으로서의 업무를 처리하여 왔으므로" -/
  a1 : w.branchSubstance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : BranchOk w := by
  exact ⟨ha.a1, Or.inl hf.f9⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6549
    eventKind := .branch
    regDate := some 20010807
    acqDate := some 20010807
    branchRegistered := some true
    branchSubstance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2005Du13469
