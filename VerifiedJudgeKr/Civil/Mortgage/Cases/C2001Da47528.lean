import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2001-11-09 선고 2001다47528 (근저당권말소)

원문: precedent-kr `민사/대법원/대법원_2001-11-09_2001다47528.md` (sha256 `abd8a59777dcbad9…`).
문장 대장: `docs/mort360/ledger/2001다47528.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2001Da47528

namespace I1

/-!
## 쟁점 2001다47528-1 — 보정용

법원의 결론: 피담보채권이 확정되었다
[s13] 원문: "45일이 경과한 1999. 12. 17. 피담보채무가 확정되었다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: fix_settle
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 계약해지의 의사표시를 한 날인 1999. 11. 2.로부터" -/
  f1 : w.settleNoticeOn = some 19991102
  /-- [s13] 원문: "채권자 앞으로 도달한 날로부터 45일이 경과한 때에 해지의 효력이 발생하며 이 때 피담보채무가 확정된다고 약정" -/
  f2 : w.settleDays = some 45

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "근저당권설정계약을 해지하고 피담보채무를 확정시키고자 하는 의사표시가 포함되어 있다고 볼 수 있고" -/
  a1 : w.settleNoticeValid

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : FixedOn w 19991217 := by
  exact Or.inr ⟨ha.a1, 19991102, 45, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    settleNoticeOn := some 19991102
    settleDays := some 45
    settleNoticeValid := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001다47528-2 — 보정용

법원의 결론: 우선변제가 최고액에서 막힌다
[s15] 원문: "나머지 금 1,000만 원의 범위 내에서 피담보채무를 변제한 다음 이 사건 근저당권의 소멸을 청구할 수 있다고 할 것임"

**미증명** (rule_gap): 확정과 제3취득자 지위는 증명된다. 그러나 확정을 전제로 미리 대위변제한 800만 원을 최고액 1,800만 원에서 공제하여 남은 1,000만 원만 갚으면 된다는 법리가 규칙에 없다. RemainingMax는 공동근저당의 우선변제에만 적용된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 계약해지의 의사표시를 한 날인 1999. 11. 2.로부터" -/
  f1 : w.settleNoticeOn = some 19991102
  /-- [s13] 원문: "채권자 앞으로 도달한 날로부터 45일이 경과한 때에 해지의 효력이 발생하며 이 때 피담보채무가 확정된다고 약정" -/
  f2 : w.settleDays = some 45
  /-- [s15] 원문: "채권최고액 금 1,800만 원" -/
  f3 : w.maxAmount = some 18000000
  /-- [s13] 원문: "원고는 이 사건 근저당부동산을 매수하여 그 앞으로 소유권이전등기를 한 다음" -/
  f4 : w.party = some .acquirer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "근저당권설정계약을 해지하고 피담보채무를 확정시키고자 하는 의사표시가 포함되어 있다고 볼 수 있고" -/
  a1 : w.settleNoticeValid

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : FixedOn w 19991217 ∧ ∃ p, w.party = some p ∧ LimitedToMax p := by
  exact ⟨Or.inr ⟨ha.a1, 19991102, 45, hf.f1, hf.f2, by decide⟩, .acquirer, hf.f4, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    settleNoticeOn := some 19991102
    settleDays := some 45
    settleNoticeValid := True
    maxAmount := some 18000000
    party := some .acquirer }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2001Da47528
