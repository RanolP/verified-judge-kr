import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1991-03-12 선고 90누6972 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-03-12_90누6972.md` (sha256 `01d22bdbeb7a3c9a…`).
문장 대장: `docs/vat6/ledger/90누6972.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu6972

namespace I2

/-!
## 쟁점 90누6972-2 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s15] 원문: "기부채납한 것은 용역의 공급에 해당함에도"

**미증명** (rule_gap): 놀이동산시설이 준공과 동시에 서울특별시에 원시 귀속되어 원고가 인도·양도한 재화가 없다는 것이 근거다. 원시 귀속을 뜻하는 원인 값과 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "놀이동산을 준공하여" -/
  f1 : w.object = some .building

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C90Nu6972
