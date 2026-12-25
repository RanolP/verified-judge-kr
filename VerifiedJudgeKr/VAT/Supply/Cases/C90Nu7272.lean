import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1991-04-26 선고 90누7272 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-26_90누7272.md` (sha256 `5cda67878c4ca0f6…`).
문장 대장: `docs/vat6/ledger/90누7272.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu7272

namespace I1

/-!
## 쟁점 90누7272-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s13] 원문: "재화의 공급에 해당한다고는 할 수 없으나"

**미증명** (rule_gap): 항만시설이 국가에 원시 귀속되어 원고가 양도한 재화가 없다는 것이 근거다. 원시 귀속을 뜻하는 원인 값과 규칙이 없다(용역 공급은 이 영역 목표가 아니다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 항만시설" -/
  f1 : w.object = some .building

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C90Nu7272
