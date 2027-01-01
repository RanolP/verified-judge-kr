import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2010-12-09 선고 2010두15452 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-12-09_2010두15452.md` (sha256 `fa4e467be06a7740…`).
문장 대장: `docs/pit98/ledger/2010두15452.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2010Du15452

namespace I2

/-!
## 쟁점 2010두15452-2 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s26] 원문: "원심의 위와 같은 조치 또한 옳고"

이 판결이 스스로 세운 법리로 증명함: obstacle_compensation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "구 소득세법(2009. 12. 31. 법률 제9897호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 9897
  /-- [m5] 원문: "구 소득세법 시행령(2008. 10. 7. 대통령령 제21062호로 개정되기 전의 것) 제162조 제1항" -/
  f2 : w.decreeBefore = some 21062
  /-- [s23] 원문: "이 사건 건물의 양도시기는" -/
  f3 : w.acquisition = false
  /-- [s23] 원문: "위 유보금의 수령일인 2007. 9. 7." -/
  f4 : w.compensationDone = some 20070907
  /-- [s24] 원문: "2007. 8. 24." -/
  f5 : w.coCompensationDone = some 20070824
  /-- [s15] 원문: "이 사건 건물 시가 상당의 보상금 지급이 포함된 이 사건 약정에 의하여, 공익사업의 사업시행자인 경기지방공사는 위 건물에 대한 소유권이전등기청구권가등기를 경료함과 아울러 위 건물을 철거할 수 있게 되었고" -/
  f6 : w.kind = .obstacle

theorem holding (w : World) (hf : Findings w) : (¬ PaymentExcepted w → Timing w .payment 20070907) ∧ (¬ PaymentExcepted (coOwner w) → Timing (coOwner w) .payment 20070824) := by
  refine ⟨fun h => .pay h (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) (.compensation 20070907 hf.f6 hf.f4), fun h => .pay h (newAct_of_date (by simp [coOwner, hf.f1]) (by simp [coOwner, decreeAllows, hf.f2]) (by decide)) (.compensation 20070824 ?_ ?_)⟩
  · simpa [coOwner] using hf.f6
  · simpa [coOwner] using hf.f5

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9897
    decreeBefore := some 21062
    kind := .obstacle
    compensationDone := some 20070907
    coCompensationDone := some 20070824 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TransferDate.Cases.C2010Du15452
