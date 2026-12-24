import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2004-02-13 선고 2002두10384 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-13_2002두10384.md` (sha256 `8a8e5c7f515ef4aa…`).
문장 대장: `docs/vat26/ledger/2002두10384.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2002Du10384

namespace I1

/-!
## 쟁점 2002두10384-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s7] 원문: "면세대상인 금융·보험용역에 해당하지 않는다"

**미증명** (rule_gap): 복권판매대행이 은행업에 필수적으로 부수하는지가 다툼의 절반이고, 그 판단 하나가 목표의 '부수가 아니다' 부분 그대로다. 필수적 부수를 원자 사실에서 정하는 기준이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "금융기관이 제공하는 복권판매대행용역" -/
  f1 : w.activity = .lotterySalesAgency

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.necessarilyIncidental → ¬ CoreFinance w ∧ ¬ w.necessarilyIncidental := by
  intro h
  exact ⟨by simp [CoreFinance, hf.f1], h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .lotterySalesAgency }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2002Du10384
