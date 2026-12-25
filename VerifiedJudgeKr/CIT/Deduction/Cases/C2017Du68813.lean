import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2021-09-16 선고 2017두68813 (교육세및법인세부과처분취소청구)

원문: precedent-kr `세무/대법원/대법원_2021-09-16_2017두68813.md` (sha256 `d048bb5dec4a9bb0…`).
문장 대장: `docs/cit19/ledger/2017두68813.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2017Du68813

namespace I3

/-!
## 쟁점 2017두68813-3 — 검증용(사후 검증)

법원의 결론: 손금에 산입한다
[s73] 원문: "이 사건 용역비는 원고의 사업과 관련하여 지출된 비용으로서 일반적으로 용인되는 통상적인 것으로서 손금에 해당한다고 보아야 한다"

**미증명** (rule_gap): 사업 관련 통상적 비용인지가 다툼이다. 전문가 도움의 필요, 용역 수행, 특수관계 없는 협상으로 정한 금액이라는 사정을 손비 요건으로 잇는 규칙이 없고, '통상적'이라는 판단을 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s77] 원문: "원고는 이 사건 컨설팅계약에 따라 ○○은행 퇴직자에게 월 13,200,000원의 용역비를 지급하였는데" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Deduction.Cases.C2017Du68813
