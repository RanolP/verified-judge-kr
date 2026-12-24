import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1998-07-10 선고 97누12778 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-07-10_97누12778.md` (sha256 `b9925a5848f55b18…`).
문장 대장: `docs/vat6/ledger/97누12778.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C97Nu12778

namespace I1

/-!
## 쟁점 97누12778-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "목욕장사업 자체를 양도대상으로 삼은 것으로 인정하기에 부족하다고 판단한 조치는 정당"

**미증명** (no_facts): 영업권 평가, 비품, 종업원 승계에 관해 납세자의 주장·입증이 없다는 것뿐이다. 넘긴 것·넘기지 않은 것, 양수인의 사업에 관한 인정사실이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 가락동 부동산" -/
  f1 : w.object = some .realEstate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C97Nu12778
