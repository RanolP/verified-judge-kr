import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2013-10-11 선고 2013두10519 (양도소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-11_2013두10519.md` (sha256 `44da7f9ebc2af912…`).
문장 대장: `docs/pit94/ledger/2013두10519.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2013Du10519

namespace I1

/-!
## 쟁점 2013두10519-1 — 보정용

법원의 결론: 과세대상 자산의 양도로 과세한 것이 적법하다
[s14] 원문: "구 소득세법 제104조 제1항 제3호 소정의 미등기 양도자산에 관한 중과세율을 적용하여야 한다"

이 판결이 스스로 세운 법리로 증명함: buyer_position, unregistered_possible
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2003. 12. 30. 법률 제7006호로 개정되기 전의 것) 제94조 제1항 제1호" -/
  f1 : w.lawBefore = some 7006
  /-- [s13] 원문: "원고는 소외 1에게 계약금 1억 원을 지급한 상태에서 2002. 6. 8. 소외 2와 사이에 이 사건 토지를 대금 24억 원에 매도한다는 내용의 부동산 매매계약을 체결하고" -/
  f2 : w.asset = some .unpaidPurchase
  /-- [s13] 원문: "소외 3으로부터 잔금 21억 원을 지급받아 소외 1에게 그중 7억 원을 제1 매매계약에 기한 잔금으로 지급하였고" -/
  f3 : w.vendorPaidInFull = true
  /-- [s14] 원문: "원고 명의의 소유권이전등기를 하지 아니한 채 곧바로 소외 3에게 소유권이전등기를 마쳐 주었으므로" -/
  f4 : w.selfRegistered = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고가 계속하여 제1 매매계약상 권리의무관계 내지 매수인의 지위를 그대로 유지하고 있었던" -/
  a1 : w.keptBuyerPosition

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LandItem w ∧ ¬ RightItem w ∧ (w.exemptUnregistered ≠ some true → UnregisteredAsset w) := by
  have hl : LandItem w := ⟨Or.inr ⟨7006, hf.f1, by omega⟩, Or.inr (Or.inr (Or.inr ⟨hf.f2, ha.a1⟩))⟩
  refine ⟨hl, ?_, fun he => ⟨Or.inr ⟨7006, hf.f1, by omega⟩, ⟨7006, hf.f1, by omega⟩, Or.inl hl, hf.f3, hf.f4, he⟩⟩
  intro h
  simp [RightItem, hf.f2] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7006
    asset := some .unpaidPurchase
    keptBuyerPosition := True
    vendorPaidInFull := true
    selfRegistered := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C2013Du10519
