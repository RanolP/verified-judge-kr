import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1985-11-26 선고 85누332 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-26_85누332.md` (sha256 `fdd8d7010e0d8fc5…`).
문장 대장: `docs/pit96/ledger/85누332.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C85Nu332

namespace I2

/-!
## 쟁점 85누332-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "일부 부동산소개업자들이 사용하고 있는 전산자표에 나타난 가액을 주택청약예금증서의 양도에 관한 기준시가로 삼을 수는 없고 오히려 위 인정의 양도대금 금 5,500,000원을 양도가액으로 보아야 한다고 판시하고 있는바, 원심의 증거취사와 사실인정 및 그 판단의 과정을 검토해보니 원심의 위 조치는 정당하고"

**미증명** (rule_gap): 법원의 이유는 주택청약예금증서에 관하여 시행령이 정한 기준시가가 정해진 바 없으므로 부동산소개업자의 전산자료 가액을 기준시가로 삼을 수 없다는 것이다. 규칙은 기준시가 자체의 존부·적법성을 담지 않는다(rules_notes '규칙에 없는 것'). 그와 별개로 판결문에는 과세관청이 어떤 기준으로 과세했는지 직접 말하는 구절이 없고(전산자료 가액을 기준시가로 삼았다는 것은 원심 판시에서 미루어 짐작될 뿐이다), 실지취득가액을 인정한 구절도 없어(액면 5,000,000원·프리미엄 500,000원만 있음) Found w를 세울 수 없다. 실지거래가액 원칙 시기이고 신고가 없었으며 실지양도가액이 인정되었다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "주택청약예금통장을 1982.5.6 프레미엄 500,000원을 붙여 5,500,000원에 그의 사위인 소외인에게 양도함에 있어" -/
  f1 : w.transferDate = some 19820506
  /-- [s9] 원문: "위 인정의 양도대금 금 5,500,000원을 양도가액으로 보아야 한다" -/
  f2 : w.transferPrice = some 5500000
  /-- [s9] 원문: "그의 사위인 소외인에게 양도함에 있어" -/
  f3 : w.transferredTo = .individual
  /-- [s9] 원문: "양도차익예정신고 또는 과세표준확정신고를 하지 아니하여" -/
  f4 : w.prelim = .none
  /-- [s9] 원문: "양도차익예정신고 또는 과세표준확정신고를 하지 아니하여" -/
  f5 : w.final = .none
  /-- [m1] 원문: "구 소득세법 (1982.12.31. 법률 제3576호로 개정되기 전의 것) 제23조 제4항" -/
  f6 : w.lawBefore = some 3576
  /-- [m1] 원문: "구 소득세법 시행령 (1982.12.31. 대통령령 제10977호로 개정되기 전의 것) 제115조 제1항" -/
  f7 : w.decreeBefore = some 10977

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "소득세법 제23조 제1항 제2호, 같은 법 시행령 제44조 제4항 제2호 소정의 부동산을 취득할 수 있는 권리를 양도한 경우에 해당된다고 판시하고" -/
  a1 : w.asset = .realtyRight

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : OldActualEra w ∧ NoFiling w ∧ ∃ p, w.transferPrice = some p := by
  refine ⟨?_, ⟨hf.f4, hf.f5⟩, ⟨_, hf.f2⟩⟩
  simp [OldActualEra, LawLacks, Lacks, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19820506
    transferPrice := some 5500000
    lawBefore := some 3576
    decreeBefore := some 10977
    asset := .realtyRight }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C85Nu332
