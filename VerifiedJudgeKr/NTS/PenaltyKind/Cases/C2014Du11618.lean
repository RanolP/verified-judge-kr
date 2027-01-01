import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2015-01-15 선고 2014두11618 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-01-15_2014두11618.md` (sha256 `cdcc198b171b7b5e…`).
문장 대장: `docs/nts47/ledger/2014두11618.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2014Du11618

namespace I2

/-!
## 쟁점 2014두11618-2 — 검증용(사후 검증)

법원의 결론: 결론 없음
[s27] 원문: "필요한 심리를 다하지 아니함으로써"

**미증명** (court_undetermined): 발급자의 납부의무 면탈에 관한 인식 여부를 심리하지 않았다는 이유로 파기환송했다. 결론이 정해지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "이 사건 부당과소신고가산세 부과처분" -/
  f1 : w.kind = some .underReport
  /-- [s9] 원문: "그 세금계산서상의 공급자와 실제 공급자가 다르게 적힌" -/
  f2 : w.falseInvoice = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    falseInvoice := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2014두11618-3 — 검증용(사후 검증)

법원의 결론: 적법
[s22] 원문: "납부불성실가산세 부과처분이 적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: falseInvoiceCredit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 사건 납부불성실가산세 부과처분" -/
  f1 : w.kind = some .unpaid
  /-- [s20] 원문: "이 사건 세금계산서를 교부받고 그 매입세액을 공제하여 부가가치세를 신고·납부한 것" -/
  f2 : w.payment = .falseInvoiceCredit

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "원고가 부가가치세 납부의무를 이행하지 아니한 데에 정당한 사유가 있었다고 보기도 어렵다" -/
  a1 : ¬ w.justified
  /-- [s14] 원문: "알지 못한 데에 과실이 없다고 보기 어렵다" -/
  a2 : ¬ w.innocentBuyerShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Upheld w := by
  refine ⟨?_, fun h => ha.a1 h.1⟩
  simp [Imposable, hf.f1, UnpaidBreach, hf.f2, ha.a2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .unpaid
    payment := .falseInvoiceCredit }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.PenaltyKind.Cases.C2014Du11618
