import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1990-06-26 선고 90누2062 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-06-26_90누2062.md` (sha256 `5ea271cac949ea70…`).
문장 대장: `docs/inh60/ledger/90누2062.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C90Nu2062

namespace I2

/-!
## 쟁점 90누2062-2 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s13] 원문: "옳다고 하지 않을 수 없고, 여기에 소론과 같은 위법이 없다"

**미증명** (rule_gap): 다툰 점은 법률이 저당권만 들었는데 시행령 제5조의2 제3호가 근저당권이 설정된 재산을 채권최고액으로 평가하게 한 것이 조세법률주의에 어긋나거나 위임 없는 무효의 규정인지다(s9). 시행령 규정의 효력을 가리는 규칙이 없다. 이전등기 당시 근저당권이 있었다는 사실에서 "근저당권이 설정된 재산"이라고 하는 것은 다툼이 없는 자명한 말이어서 증명으로 치지 않는다. 다른 방법으로 평가한 가액을 말하는 구절도 없어 채권최고액이 증여가액이 된다는 결론도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제4항" -/
  f1 : w.act = some .old
  /-- [s13] 원문: "근저당권의 피담보채권최고액 합계 630,000,000원을 증여가액으로 보면서" -/
  f2 : w.cause = .gift

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C90Nu2062
