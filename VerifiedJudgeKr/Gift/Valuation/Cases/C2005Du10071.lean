import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2007-08-23 선고 2005두10071 (증권거래세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-08-23_2005두10071.md` (sha256 `ea5f9a9fae67cf73…`).
문장 대장: `docs/inh60/ledger/2005두10071.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2005Du10071

namespace I1

/-!
## 쟁점 2005두10071-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s33] 원문: "소외 1 주식회사 주식의 순자산가치를 평가한 후 이를 증권거래세 과세표준의 근거로 삼은 것은 옳고"

**미증명** (rule_gap): 이 쟁점은 증권거래세 과세표준이다. 구 증권거래세법 제7조는 양도가액을 알 수 없거나 양도가액이 평가방법에 의한 가액보다 낮으면 평가액을 과세표준으로 하는데, 규칙(Lawful)은 상속세 및 증여세법 제60조의 구조(시가를 산정하기 어려운 경우에만 보충적 평가)만 담고 있어 이 요건을 말하지 못한다. 평가기준일도 상속개시일·증여일이 아니라 양도일(1999. 12. 30.)이어서 w.baseDate·w.cause로 옮기지 못했다. HardToAssess w를 말하는 구절도 이 쟁점에는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "상속세 및 증여세법 제60조 제3항" -/
  f1 : w.act = some .ietga
  /-- [s33] 원문: "구 증권거래세법상 비상장주식의 양도가액 평가방법" -/
  f2 : w.asset = .unlistedShare

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "소외 1 주식회사 주식의 순자산가치를 평가한 후 이를 증권거래세 과세표준의 근거로 삼은 것은 옳고" -/
  a1 : w.suppApplied

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .unlistedShare
    suppApplied := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2005Du10071
