import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2008-01-18 선고 2005두8030 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-01-18_2005두8030.md` (sha256 `2eb763684ca34a58…`).
문장 대장: `docs/nts14/ledger/2005두8030.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2005Du8030

namespace I1

/-!
## 쟁점 2005두8030-1 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s21] 원문: "채증법칙 위배 등의 위법이 없다"

**미증명** (rule_gap): 명목상 대표이사가 아닌지가 다툼이다. 실제 수행한 업무와 보수 수령은 인정사실로 있으나, 이 사실에서 "명목상 대표자가 아니다"를 끌어내는 일반 법리가 판결문에 없다. 원심의 "실질적으로 관여한 자" 판단은 결론 자체라 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "대표이사로 취임" -/
  f1 : .holder ∈ w.titled
  /-- [s16] 원문: "행정적 업무를 실제 수행하였고" -/
  f2 : .holder ∈ w.operated
  /-- [s16] 원문: "약정한 보수의 일부를 받은" -/
  f3 : .holder ∈ w.received

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    operated := [.holder],
    received := [.holder] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두8030-2 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s29] 원문: "이 사건 대표자 인정상여 처분 및 종합소득세 부과처분의 위법 여부와 상관이 없다"

이 판결이 스스로 세운 법리로 증명함: estimate_bonus
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "법인세 과세표준을 추계조사·결정 방법에 의하여 산정한 후" -/
  f1 : w.estimatedAssessment = true
  /-- [s29] 원문: "법인등기부상 대표이사인 원고" -/
  f2 : .holder ∈ w.registeredCEO
  /-- [s29] 원문: "원고에게 상여로 처분하였고, 이에 따라 피고가 이 사건 종합소득세 부과처분" -/
  f3 : w.taxed = some .holder

theorem holding (w : World) (hf : Findings w) : EstimatedBonusToCEO w := by
  exact ⟨hf.f3, fun _ => .estimated hf.f1 hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registeredCEO := [.holder],
    estimatedAssessment := true,
    taxed := some .holder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C2005Du8030
