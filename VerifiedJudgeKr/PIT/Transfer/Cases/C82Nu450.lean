import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1983-05-10 선고 82누450 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-05-10_82누450.md` (sha256 `0a08e79cf35ab3a0…`).
문장 대장: `docs/pit88/ledger/82누450.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C82Nu450

namespace I1

/-!
## 쟁점 82누450-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s19] 원문: "본건 과세처분을 위법하다고 단정한 원심판결의 조치는 정당"

이 판결이 스스로 세운 법리로 증명함: buyer_position
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1977.8.12" -/
  f1 : w.date = some 19770812
  /-- [s9] 원문: "원고등 6인의 매수인으로서의 권리의무를 양도하되" -/
  f2 : w.asset = some .buyerPosition
  /-- [s9] 원문: "매수인으로서의 권리의무를 양도하되" -/
  f4 : w.form = some .sale

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "23.4퍼센트에 해당하는 금 67,873,876원만 지급" -/
  a1 : ¬ w.paidNearlyAll

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Transfer w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2, ha.a1, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19770812
    asset := some .buyerPosition
    form := some .sale }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C82Nu450
