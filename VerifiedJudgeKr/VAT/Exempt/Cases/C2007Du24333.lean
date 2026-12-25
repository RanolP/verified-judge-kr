import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2009-10-15 선고 2007두24333 (부가가치세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-10-15_2007두24333.md` (sha256 `08b0beb88f738cf5…`).
문장 대장: `docs/vat26/ledger/2007두24333.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2007Du24333

namespace I1

/-!
## 쟁점 2007두24333-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s9] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 현금인출 보조가 '수납·지급대행용역'(시행령 제33조 제4항 제1호 단서)과 동일·유사한지를 정하는 기준이 없다. 그 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 현금자동지급기를 설치·관리하면서 은행에게 은행이 본래 그 고객에게 제공하는 현금인출·계좌이체와 잔액조회 서비스를 보조하여 주고" -/
  f1 : w.activity = .atmAssistance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .atmAssistance }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2007Du24333
