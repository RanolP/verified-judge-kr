import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2004-02-13 선고 2002두12144 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-13_2002두12144.md` (sha256 `a053271474c408e1…`).
문장 대장: `docs/vat26/ledger/2002두12144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2002Du12144

namespace I1

/-!
## 쟁점 2002두12144-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s11] 원문: "원심의 위와 같은 인정과 판단은 정당하고"

**미증명** (rule_gap): 복권 판매업과 판매대행을 가르는 일반 기준이 조문이나 판결의 법리에 없다. 위험 부담, 업무 주도, 수수료 성격 등을 종합한 실질 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 계약서상 문언과는 달리 미판매복권을 기술금융에 반품함으로써 판매실적 저조로 인한 위험을 전혀 부담하지 아니한 점" -/
  f1 : w.bearsSalesRisk = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bearsSalesRisk := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2002Du12144
