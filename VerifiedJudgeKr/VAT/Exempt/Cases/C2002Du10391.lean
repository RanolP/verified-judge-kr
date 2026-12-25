import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2004-01-29 선고 2002두10391 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-01-29_2002두10391.md` (sha256 `0067cc9584406d2c…`).
문장 대장: `docs/vat26/ledger/2002두10391.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2002Du10391

namespace I1

/-!
## 쟁점 2002두10391-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s9] 원문: "원심의 위와 같은 인정과 판단은 정당하고"

**미증명** (rule_gap): 복권 판매업(재화 공급)과 판매대행(용역)을 가르는 일반 기준이 조문이나 이 판결의 법리에 없다. 법원은 승인 절차, 무담보, 무제한 반품을 종합해 실질이 대행이라고 판단했고 그 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 복권의 판매에 대하여 아무런 책임을 부담하지 않는" -/
  f1 : w.bearsSalesRisk = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bearsSalesRisk := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2002Du10391
