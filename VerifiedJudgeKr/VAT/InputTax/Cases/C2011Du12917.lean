import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2013-09-26 선고 2011두12917 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-09-26_2011두12917.md` (sha256 `a7b204e99bad0fb3…`).
문장 대장: `docs/vat17/ledger/2011두12917.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2011Du12917

namespace I1

/-!
## 쟁점 2011두12917-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s34] 원문: "손비의 요건 등에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써"

**미증명** (court_undetermined): 설립 전 지출원인 용역비가 손비 요건을 갖추었는지 더 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2001. 4.경부터 지급한 합계 321,567,000원의 용역대가" -/
  f1 : w.supplyYear = some 2001

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 2001 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2011Du12917
