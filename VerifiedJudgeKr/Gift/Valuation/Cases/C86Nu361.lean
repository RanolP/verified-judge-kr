import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1986-09-23 선고 86누361 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-23_86누361.md` (sha256 `a7851e7ac1bcf6b3…`).
문장 대장: `docs/inh60/ledger/86누361.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C86Nu361

namespace I1

/-!
## 쟁점 86누361-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s29] 원문: "같은 취지에서 소론의 주장을 배척한 원심판단은 정당하고"

**미증명** (rule_gap): 쟁점은 근저당권이 설정된 상속재산을 채권최고액으로 평가하는 특례(구 상속세법 제9조 제4항, 시행령 제5조의2 제3호)와, 공동저당 여부를 상속개시 당시 기준으로 판단하는지다. 규칙은 이 특례(현행 법 제66조에 해당)를 옮기지 않았고, Lawful w는 시가 평가와 보충적 평가만 다룬다. 채권최고액 평가는 method(market·supplementary)의 어느 쪽도 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "이 사건 상속개시 당시(82.4.2)" -/
  f2 : w.cause = .inheritance
  /-- [s9] 원문: "이 사건 상속개시 당시(82.4.2)" -/
  f3 : w.baseDate = 19820402
  /-- [s17] 원문: "이 사건에서 문제된 상속재산(부산진구 부전동 194-7 대 403평방미터)" -/
  f4 : w.asset = .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19820402
    asset := .land }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C86Nu361
