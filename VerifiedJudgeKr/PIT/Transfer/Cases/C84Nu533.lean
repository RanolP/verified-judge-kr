import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1985-02-13 선고 84누533 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-02-13_84누533.md` (sha256 `b7fbff9f08f05c77…`).
문장 대장: `docs/pit88/ledger/84누533.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C84Nu533

namespace I1

/-!
## 쟁점 84누533-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s11] 원문: "같은 취지의 원심판결은 정당"

이 판결이 스스로 세운 법리로 증명함: buyer_position
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1977.5.18" -/
  f1 : w.date = some 19770518
  /-- [s10] 원문: "매수인의 지위를 위 소외 회사에게 양도하기로" -/
  f2 : w.asset = some .buyerPosition
  /-- [s10] 원문: "위 채무변제의 방법으로" -/
  f4 : w.form = some .dacion

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "금 23,100,000원에 매수함에 있어 계약당일 계약금 금 2,310,000원을 지급하고 나머지 대금은 1976.3.29에 금 5,220,000원 같은해 9.29에 금 5,190,000원을 각 나누어 지급하기로 약정하고 위 약정에 따라 매매대금중 1976.9.29까지 계금 12,720,000원을 지급하였는데" -/
  a1 : ¬ w.paidNearlyAll

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Transfer w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2, ha.a1, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19770518
    asset := some .buyerPosition
    form := some .dacion }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C84Nu533
