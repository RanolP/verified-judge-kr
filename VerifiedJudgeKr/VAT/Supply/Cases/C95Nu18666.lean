import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1996-10-11 선고 95누18666 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-10-11_95누18666.md` (sha256 `45aa496a944fd4e6…`).
문장 대장: `docs/vat6/ledger/95누18666.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C95Nu18666

namespace I1

/-!
## 쟁점 95누18666-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s8] 원문: "폐업일을 위와 같이 1993. 7. 10.로 본 것은 정당"

**미증명** (rule_gap): 다툼은 폐업신고 없이 폐업공고일에 실질적으로 폐업했는지다. 실질 폐업일을 사실(폐업공고·가동 중단)에서 정하는 규칙이 없고, closedOn을 그 날로 받으면 다툼의 판단이 전제가 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "화학섬유의 제조·가공업 등을 영위" -/
  f1 : w.business = some .manufacture
  /-- [s8] 원문: "재고자산" -/
  f2 : w.heldAtClosure = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .manufacture
    heldAtClosure := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C95Nu18666
