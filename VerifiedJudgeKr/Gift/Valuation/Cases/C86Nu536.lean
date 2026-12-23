import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1987-06-23 선고 86누536 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-06-23_86누536.md` (sha256 `51d8c1ddda999bb6…`).
문장 대장: `docs/inh60/ledger/86누536.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C86Nu536

namespace I1

/-!
## 쟁점 86누536-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s17] 원문: "상속세법 제9조 제4항의 규정취지를 오해하여 아무런 근거없이 동 규정의 적용을 배제한 위법을 저지른 것이라 할 것이므로 이를 지적하는 논지는 이유있다"

**미증명** (rule_gap): 쟁점은 근저당권이 설정된 상속재산은 상속개시 당시 현황에 의한 가액과 채권최고액 가운데 큰 금액으로 평가해야 한다는 특례(구 상속세법 제9조 제4항 제1호, 시행령 제5조의2 제3호)다. 규칙은 이 특례를 옮기지 않았고 Lawful w는 시가 평가와 보충적 평가만 다룬다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "상속세법 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s15] 원문: "원고들의 상속개시당시" -/
  f2 : w.cause = .inheritance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C86Nu536
