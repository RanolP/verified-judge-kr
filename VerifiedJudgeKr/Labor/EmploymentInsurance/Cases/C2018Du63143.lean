import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2022-12-15 선고 2018두63143 (고용촉진지원금반환명령등취소청구)

원문: precedent-kr `일반행정/대법원/대법원_2022-12-15_2018두63143.md` (sha256 `ac5649d1623a1fff…`).
문장 대장: `docs/empins70/ledger/2018두63143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2018Du63143

namespace I1

/-!
## 쟁점 2018두63143-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s29] 원문: "근로계약기간의 정함이 없다고 기재하였다는 것만으로는 고용촉진 지원금을 지급받기 위한 요건이 갖추어졌다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: unemployed_required
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "피고에게 고용촉진 지원금 지급을 신청하여 3회분을 수령하고" -/
  f1 : w.program = .subsidy
  /-- [s22] 원문: "고용촉진 지원금 부정수급액의 반환명령" -/
  f2 : w.measure = .refundFraud
  /-- [s21] 원문: "피고에게 고용촉진 지원금 지급을 신청하여 3회분을 수령하고" -/
  f3 : w.recipient = some .self
  /-- [s26] 원문: "2015. 4. 22. 당시 이 사건 근로자들은 실업자가 아니었다" -/
  f4 : w.reqFact = some .hiredNotUnemployed

theorem holding (w : World) (hf : Findings w) : Unqualified w := by
  simp only [Unqualified, hf.f4]
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .self
    reqFact := some .hiredNotUnemployed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2018Du63143
