import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1990-06-08 선고 90누1106 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-06-08_90누1106.md` (sha256 `f5b11284ed1ed5ff…`).
문장 대장: `docs/inh60/ledger/90누1106.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C90Nu1106

namespace I1

/-!
## 쟁점 90누1106-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s13] 원문: "피고가 위 대지의 상속재산으로서의 가액을 평가함에 있어서 위 각 근저당권이 담보하는 채권의 최고액을 기준으로 한 것이 어차피 위법한 것이라는 결론에 있어서는 마찬가지어서"

**미증명** (rule_gap): 쟁점은 구 상속세법 제9조 제4항, 시행령 제5조의2 제2호·제3호(공동저당권·근저당권이 설정된 재산의 평가 특례)의 적용이다. 법원은 근저당권이 상속개시(1984. 10. 21.) 뒤인 1986. 3. 7.~7. 16.에 설정되었으므로 특례의 대상이 아니라고 했다. 규칙은 이 특례를 옮기지 않았고, World에는 근저당권 설정일·채권최고액을 적을 필드가 없으며, 평가방법(market·supplementary)으로는 채권최고액 기준 평가를 나타낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s13] 원문: "원고들의 피상속인인 소외인이 사망함으로써 이 사건 상속이 개시된" -/
  f2 : w.cause = .inheritance
  /-- [s13] 원문: "이 사건 상속이 개시된 1984.10.21." -/
  f3 : w.baseDate = 19841021
  /-- [s13] 원문: "위 대지에 관하여 위 각 근저당권이 설정되었음이 명백하여" -/
  f4 : w.asset = .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19841021
    asset := .land }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C90Nu1106
