import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 1997-09-05 선고 96누16315 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-09-05_96누16315.md` (sha256 `adb0ebbef72cc842…`).
문장 대장: `docs/pit20/ledger/96누16315.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C96Nu16315

namespace I1

/-!
## 쟁점 96누16315-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s9] 원문: "같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 판결문은 수탁보증인 일반에 관한 설시(s8)만 있고, 원고가 보증인으로서 구상금 판결에 따라 지연손해금을 받았다는 이 사건 사실을 말하는 문장이 없다.
-/

end I1

namespace I2

/-!
## 쟁점 96누16315-2 — hold-out(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s13] 원문: ""계약의 위약 또는 해약으로 인하여 받는 위약금과 배상금"에 해당하지 아니한다"

이 판결이 스스로 세운 법리로 증명함: statutory_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "여기서 말하는 법정이자는 대여금으로 인한 것이 아니어서" -/
  f1 : w.payment = some .statutoryInterest

theorem holding (w : World) (hf : Findings w) : ¬ ContractDamages w := by
  intro h
  rcases h.2.2 with h1 | h1
  · exact absurd (hf.f1.symm.trans h1) (by decide)
  · exact absurd (hf.f1.symm.trans h1.1) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payment := some .statutoryInterest }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.IncomeClass.Cases.C96Nu16315
