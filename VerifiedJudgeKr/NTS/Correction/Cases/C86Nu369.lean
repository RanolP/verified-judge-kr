import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 1990-02-13 선고 86누369 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-13_86누369.md` (sha256 `b64f92a8a4248558…`).
문장 대장: `docs/nts22/ledger/86누369.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C86Nu369

namespace I1

/-!
## 쟁점 86누369-1 — hold-out(사후 검증)

법원의 결론: 납세자의 주장을 받아들인다
[s9] 원문: "소득세법에 의한 양도소득세를 부과할 수 있다고 본 원심의 판단은 이 사건 과세에 적용할 법규의시간적 범위에 관한 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: accrual_law, interim_payment_date, later_payment_same_contract
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 1974.3.11. 이 사건 토지에 관한 중도금 일부를 영수한" -/
  f1 : w.interimPaidOn = some 19740311
  /-- [s7] 원문: "이에 따라 위 금원을 수령하고" -/
  f2 : w.paidInFull = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "기록에 나타난 화해내용에 비추어 새로운 계약으로 보여지지 아니한다" -/
  a1 : ¬ w.newContract

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CapitalGainsTaxInapplicable w := by
  exact ⟨19740311, hf.f1, by decide, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    interimPaidOn := some 19740311
    paidInFull := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C86Nu369
