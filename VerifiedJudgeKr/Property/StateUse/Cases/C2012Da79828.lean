import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2013-01-24 선고 2012다79828 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2013-01-24_2012다79828.md` (sha256 `82f9ca993c9b77b5…`).
문장 대장: `docs/stateprop72/ledger/2012다79828.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2012Da79828

namespace I1

/-!
## 쟁점 2012다79828-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "필요한 심리를 하지 않음으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 법원은 변상금부과처분이 실제로 있었는지, 있었다면 당연무효이거나 취소되었는지를 심리하라고 파기환송했다. 부과처분이 있었다면 반환청구를 받아들일 수 없다는 것은 조건을 붙인 설시이고, 이 사건에서 돌려받을 수 있는지는 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고의 이 사건 부당이득반환청구" -/
  f1 : w.claim = some .refund

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .refund }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2012Da79828
