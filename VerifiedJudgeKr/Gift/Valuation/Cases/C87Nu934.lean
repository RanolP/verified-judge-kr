import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1988-12-13 선고 87누934 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-12-13_87누934.md` (sha256 `40b6db0b527bc894…`).
문장 대장: `docs/inh60/ledger/87누934.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C87Nu934

namespace I1

/-!
## 쟁점 87누934-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s24] 원문: "원심은 같은 취지에서 피고의 이 사건 과세처분이 정당하다고 판시하였는 바 이는 옳게 수긍이 가고"

**미증명** (rule_gap): 쟁점은 근저당권이 설정된 재산을 채권최고액으로 평가하도록 한 구 상속세법 시행령 제5조의2 제3호가 모법의 위임 없는 무효 규정인지, 조세법률주의·실질과세 원칙에 반하는지다. 규칙은 이 특례(구 상속세법 제9조 제4항)를 옮기지 않았고, 시행령 규정의 효력은 규칙의 대상이 아니다. 판결문에는 이 사건의 사실(상속개시일, 재산, 채권최고액, 과세관청의 평가 내용)을 말하는 문장이 하나도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제4항" -/
  f1 : w.act = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C87Nu934
