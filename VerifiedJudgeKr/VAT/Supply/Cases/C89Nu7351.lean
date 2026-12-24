import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1990-04-27 선고 89누7351 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-04-27_89누7351.md` (sha256 `0d86389ee55891b9…`).
문장 대장: `docs/vat6/ledger/89누7351.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C89Nu7351

namespace I2

/-!
## 쟁점 89누7351-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다

**미증명** (court_undetermined): 대법원은 임대업에 제공한 건물의 양도가 재화의 공급인지 원심이 판단하지 않았다고 파기환송했고 스스로 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "건물을 신축하고" -/
  f1 : w.object = some .building
  /-- [s13] 원문: "부동산임대업(1978.3.1.사업자등록)을 영위" -/
  f2 : w.business = some .rental

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .rental }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C89Nu7351
