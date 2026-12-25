import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2016-10-27 선고 2016두39726 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-10-27_2016두39726.md` (sha256 `dad478febe39b632…`).
문장 대장: `docs/pit20/ledger/2016두39726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2016Du39726

namespace I1

/-!
## 쟁점 2016두39726-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s12] 원문: "원심의 이러한 판단은 정당하다"

**미증명** (rule_gap): 최대주주가 준 주식이 근로의 대가인지를 원자 사실에서 끌어내는 규칙이 없다. 이 판결의 판단은 근로소득의 정의를 그대로 말하는 다툼 대상이라 전제로 받으면 순환이다. 또 결론은 증여세 처분이 위법하다는 것(근로소득이므로)이라 unlawful의 허용 목표에 맞는 꼴도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 2007. 1.경부터 웅진에너지 주식회사(이하 ‘웅진에너지’라 한다)의 대표이사로 근무하면서" -/
  f1 : w.laborProvided = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    laborProvided := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2016Du39726
