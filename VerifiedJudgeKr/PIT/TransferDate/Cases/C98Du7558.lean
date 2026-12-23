import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2000-06-23 선고 98두7558 (방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-06-23_98두7558.md` (sha256 `14c0e67800829878…`).
문장 대장: `docs/pit98/ledger/98두7558.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C98Du7558

namespace I1

/-!
## 쟁점 98두7558-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s11] 원문: "원고의 현물출자로 인한 자산의 양도시기는 소외 회사의 설립등기를 마친 1990. 11. 7.이라고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: incorporation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제27조" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1990. 5. 1. 대통령령 제12994호로 개정되기 전의 것) 제53조 제1항" -/
  f2 : w.decreeBefore = some 12994
  /-- [s11] 원문: "원고의 현물출자로 인한 자산의 양도시기" -/
  f3 : w.acquisition = false
  /-- [s11] 원문: "원고는 소외 선미산업 주식회사(이하 '소외 회사'라 한다)를 설립하는 과정에서 1990. 8. 11. 자신이 맡고 있는 발기인 대표와의 사이에 현물출자계약서를 작성" -/
  f4 : w.kind = .corpContribution
  /-- [s11] 원문: "1990. 11. 7. 위 소외 회사의 설립등기를 마쳤다" -/
  f5 : w.incorporation = some 19901107
  /-- [s12] 원문: "피고가 이 사건 부동산의 양도가액을 산정함에 있어서 적용한 개별공시지가는 1990. 9. 1. 이후 양도분부터 적용되는 것" -/
  f6 : w.premise = some (.onOrAfter 19900901)
  /-- [s11] 원문: "1990. 8. 11. 자신이 맡고 있는 발기인 대표와의 사이에 현물출자계약서를 작성" -/
  f7 : w.contract = some 19900811

theorem holding (w : World) (hf : Findings w) : Lawful w := by
  exact (Timing.incorporation 19901107 (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) hf.f4 hf.f5).lawful hf.f6 (by simp [Premise.Fits])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 12994
    kind := .corpContribution
    incorporation := some 19901107
    contract := some 19900811
    premise := some (.onOrAfter 19900901) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C98Du7558
