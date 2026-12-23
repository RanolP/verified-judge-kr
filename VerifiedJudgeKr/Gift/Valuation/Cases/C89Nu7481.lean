import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1990-03-27 선고 89누7481 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-27_89누7481.md` (sha256 `b709186878a27e14…`).
문장 대장: `docs/inh60/ledger/89누7481.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C89Nu7481

namespace I1

/-!
## 쟁점 89누7481-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "옳다고 하지 않을 수 없고 이를 비난하는 논지는 이유없다"

**미증명** (rule_gap): 쟁점은 구 상속세법 제9조 제4항, 시행령 제5조의2 제3호(근저당권이 설정된 재산은 채권최고액과 본래의 평가액 중 큰 금액으로 평가)의 적용 범위다(증여등기 당일 근저당권이 말소된 부동산이 '근저당권이 설정된 재산'인지). 규칙은 저당권 등이 설정된 재산의 평가 특례를 옮기지 않았고, World의 평가방법(market·supplementary)으로는 채권최고액에 의한 평가를 나타낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제4항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "원고들 명의의 소유권이전등기(증여)가 이루어지기 직전까지" -/
  f2 : w.cause = .gift

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C89Nu7481
