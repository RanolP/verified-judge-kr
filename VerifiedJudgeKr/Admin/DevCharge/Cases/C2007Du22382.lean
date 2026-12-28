import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2008-03-13 선고 2007두22382 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2008-03-13_2007두22382.md` (sha256 `accda49526bd745b…`).
문장 대장: `docs/devcharge5/ledger/2007두22382.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2007Du22382

namespace I1

/-!
## 쟁점 2007두22382-1 — 보정용

법원의 결론: 실제 매입가액으로 개시시점 지가를 산정한다
[s12] 원문: "원심이 위 나머지 토지들의 경우 위 시행령상의 ‘부과개시시점 이전에 매입한 경우’에 해당한다고 본 판단은 결과적으로 옳은 것이므로"

**미증명** (no_facts): 규칙(제5호)은 매입가격이 취득세·등록세의 과세표준이 됐을 것(taxBase)과 사인에게서 샀을 것(acquisition), 매입가액이 인정됐을 것(priceShown)을 함께 요구하는데, 판결문에 나머지 토지들에 관한 그 구절이 없다. 다툰 요건인 "부과개시시점 이전에 매입"만 사실에서 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "부과개시시점인 2003. 6. 25. 이전에 매매계약이 체결되어" -/
  f1 : w.contractBefore = some true
  /-- [s12] 원문: "그 계약에서 약정한 금액대로 매매대금이 지급되었고" -/
  f2 : w.paidAsAgreed = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "그 매입가액은 정상적인 거래가격이라고 객관적으로 인정되므로" -/
  a1 : w.normalPrice

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : BoughtBefore w ∧ w.normalPrice := by
  exact ⟨Or.inr ⟨hf.f1, hf.f2⟩, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contractBefore := some true
    paidAsAgreed := some true
    normalPrice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2007Du22382
