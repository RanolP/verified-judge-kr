import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2014-02-27 선고 2010두27806 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-02-27_2010두27806.md` (sha256 `8284aedd4ce9bb60…`).
문장 대장: `docs/pit104/ledger/2010두27806.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2010Du27806

namespace I1

/-!
## 쟁점 2010두27806-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "장기임대주택을 제외한 일시적 2주택자에 대한 1세대 3주택 중과세율의 적용에 관한 법리를 오해하여 판단을 그르친 것이다"

**미증명** (court_undetermined): 대법원은 대체주택 취득 경위와 두 주택의 실제 용도를 심리하여 3주택 중과 대상으로 보지 아니할 특별한 사정이 있는지를 판단하였어야 한다고 하여 원심을 파기환송하였을 뿐(s12·s13), 중과세율 적용이 적법한지 위법한지 결론을 내지 않았다. 주택 수와 장기임대주택 수도 숫자로 적혀 있지 않다('이 사건 임대아파트들').
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 종전주택인 이 사건 아파트를 양도하기 전에" -/
  f1 : w.asset = .realEstate
  /-- [s12] 원문: "원고가 종전주택인 이 사건 아파트를 양도하기 전에" -/
  f2 : w.housing = true
  /-- [s8] 원문: "원고가 이 사건 아파트를 양도한 2007. 12. 20. 당시" -/
  f3 : w.transferDate = some 20071220

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .realEstate
    housing := true
    transferDate := some 20071220 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2010Du27806
