import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1995-02-10 선고 93누18396 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-02-10_93누18396.md` (sha256 `0bab1a253feb53c2…`).
문장 대장: `docs/vat6/ledger/93누18396.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C93Nu18396

namespace I1

/-!
## 쟁점 93누18396-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s13] 원문: "이는 부가가치세의 과세대상인 재화의 공급에 해당한다고 보아야"

**미증명** (rule_gap): 다툼은 수급회사가 채취·처분한 모래를 원고가 사업 관련 생산물로 공급한 것인지다. 대금을 공사비에서 공제했다는 사정에서 원고의 인도·양도와 사업 관련성을 끌어내는 규칙이 없고, '부수하여 생산한 모래를 인도'라는 평가를 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "모래를 채취하여 타에 처분하도록" -/
  f1 : w.object = some .movable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C93Nu18396
