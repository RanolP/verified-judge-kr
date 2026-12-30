import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2013-06-13 선고 2011두7564 (직업능력개발훈련시설 지정취소 등)

원문: precedent-kr `일반행정/대법원/대법원_2013-06-13_2011두7564.md` (sha256 `e76ee87b8f59f523…`).
문장 대장: `docs/empins70/ledger/2011두7564.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2011Du7564

namespace I1

/-!
## 쟁점 2011두7564-1 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s20] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (vocab_gap): 다툰 처분은 전 과정 3개월 위탁·인정제한과 훈련시설 지정취소다. 법원은 부정하게 받은 훈련비용이 100만 원 미만이어서 제한 대상이 아니라고 했다. `Measure`에 이 처분이 없고, 제한의 금액 하한(옛 직업능력개발법 제16조 제3항)을 말할 필드도 규칙도 없다. 부정수급액이 100만 원 미만이라는 점은 다툰 점이어서 전제로 받을 수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "그들에 대한 훈련비용을 지급받은 것" -/
  f1 : w.recipient = some .self

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .self }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두7564-2 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s26] 원문: "지급제한 1년의 처분은 위법하다고 판단한 것은 정당하고"

**미증명** (rule_gap): 법원은 옛 고용보험법 제35조 제1항의 제재 대상이 같은 법 제3장의 지원을 받은 자(받으려는 자)이고, 위탁계약으로 훈련비용을 받은 수탁자는 대상이 아니라고 했다(s25, s26). 규칙의 `Addressee`는 받은 사람의 명의만 보고 돈이 제3장의 지원인지는 보지 않으며, `NoGround`에도 제재 대상이 아니라는 사유가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "고용보험기금 지원사업에 대한 지급제한 1년의 처분" -/
  f1 : w.measure = .withhold
  /-- [s26] 원문: "지급제한 1년의 처분" -/
  f2 : w.banMonths = some 12

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := .withhold
    banMonths := some 12 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.EmploymentInsurance.Cases.C2011Du7564
