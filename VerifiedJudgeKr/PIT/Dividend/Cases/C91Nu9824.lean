import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 1992-03-31 선고 91누9824 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-03-31_91누9824.md` (sha256 `631e887ef8dd7197…`).
문장 대장: `docs/pit17/ledger/91누9824.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C91Nu9824

namespace I1

/-!
## 쟁점 91누9824-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s12] 원문: "원심판결에 소론과 같이 의제배당소득에 관한 법리를 오해하는 등의 위법이 있다고 볼 수 없으므로"

**미증명** (vocab_gap): 무상주가 재평가적립금 전입분이라는 인정은 있으나(s15) 토지 재평가차액분인지와 전입일·합병일을 말하는 문장이 없다. 재원 미구분 적립금 갈래는 1999년 전임을 날짜로 확인하거나 토지분이 아니라는 판단이 있어야 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "재평가적립금의 자본전입에 따라 배정받은 무상주" -/
  f1 : w.bonusSource = some .revaluationUnspecified

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bonusSource := some .revaluationUnspecified }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C91Nu9824
