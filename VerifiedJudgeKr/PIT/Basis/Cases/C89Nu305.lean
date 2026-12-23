import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1989-07-25 선고 89누305 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-07-25_89누305.md` (sha256 `ee9e61acc6aa4938…`).
문장 대장: `docs/pit96/ledger/89누305.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C89Nu305

namespace I1

/-!
## 쟁점 89누305-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s22] 원문: "원심으로서는 피고가 원고의 토지취득과 양도행위를 투기거래로 인정한 것이 정당한 것인지의 여부를 가려보아야 할 것이었고"

**미증명** (court_undetermined): 대법원은 취득 당시 실지거래가액을 확인할 수 없다는 이유만으로 처분을 위법하다고 한 원심을 파기하고, 피고가 투기거래(국세청장 지정 거래)로 인정한 것이 정당한지를 가려 보라고 환송했다. 처분의 적법 여부는 정하지 않았다. 취득가액을 인정할 증거가 없다는 원심 인정(s9)은 파기된 원심의 것이어서 옮기지 않았다. 피고가 쓴 기준(양쪽 실지거래가액인지 혼합인지)도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "피고가 1986.1.16.에 원고에 대하여 양도소득세 및 방위세를 부과함에 있어서" -/
  f1 : w.assessDate = some 19860116
  /-- [s22] 원문: "원고의 토지취득과 양도행위" -/
  f2 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transferDate = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessDate := some 19860116 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C89Nu305
