import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2001-12-14 선고 2000두86 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2001-12-14_2000두86.md` (sha256 `2086e54fc0cc0c7f…`).
문장 대장: `docs/stateprop72/ledger/2000두86.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2000Du86

namespace I1

/-!
## 쟁점 2000두86-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "원심이 이 점에 대하여 심리·판단함이 없이"

**미증명** (court_undetermined): 법원은 부과통지서에 요율·토지가액의 기재가 없다고 했으나, 첨부된 고지서에 산출근거가 적혔는지는 알 수 없다며 이를 심리하라고 파기환송했다. 산출근거를 적었는지(basisShown)에 관한 인정이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국유재산법시행령(2000. 7. 27. 대통령령 제16913호로 개정되기 전의 것)" -/
  f1 : w.regime = .state

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2000Du86
