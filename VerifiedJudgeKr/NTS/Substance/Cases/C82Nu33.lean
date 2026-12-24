import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1983-07-26 선고 82누33 (행정처분취소(종합소득세처분취소및방위세처분취소))

원문: precedent-kr `세무/대법원/대법원_1983-07-26_82누33.md` (sha256 `31554f5edaf96424…`).
문장 대장: `docs/nts14/ledger/82누33.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C82Nu33

namespace I1

/-!
## 쟁점 82누33-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s8] 원문: "초과하는 부분은 위법"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "3인이 각 1,500만원씩을 출자하여" -/
  f1 : .holder ∈ w.funded
  /-- [s7] 원문: "3인이 각 1,500만원씩을 출자하여" -/
  f2 : .third ∈ w.funded
  /-- [s7] 원문: "공동경영한 사업이었다" -/
  f3 : .holder ∈ w.operated
  /-- [s7] 원문: "공동경영한 사업이었다" -/
  f4 : .third ∈ w.operated
  /-- [s8] 원문: "피고의 원고에 대한 종합소득세부과처분" -/
  f5 : w.taxed = some .holder

theorem holding (w : World) (hf : Findings w) : JointBusinessTaxedByShare w := by
  exact ⟨hf.f1, hf.f2, hf.f3, hf.f4, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.holder, .third],
    operated := [.holder, .third],
    taxed := some .holder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 82누33-2 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s9] 원문: "원고 몫으로 안분계산되는 기납부세액 뿐이어야"

이 판결이 스스로 세운 법리로 증명함: joint_prepaid
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "3인이 각 1,500만원씩을 출자하여" -/
  f1 : .holder ∈ w.funded
  /-- [s7] 원문: "3인이 각 1,500만원씩을 출자하여" -/
  f2 : .third ∈ w.funded
  /-- [s7] 원문: "공동경영한 사업이었다" -/
  f3 : .holder ∈ w.operated
  /-- [s7] 원문: "공동경영한 사업이었다" -/
  f4 : .third ∈ w.operated
  /-- [s8] 원문: "편의상 원고 명의만으로 한 것" -/
  f5 : w.filedInHolderName
  /-- [s8] 원문: "피고의 원고에 대한 종합소득세부과처분" -/
  f6 : w.taxed = some .holder

theorem holding (w : World) (hf : Findings w) : JointPrepaidApportioned w := by
  exact ⟨⟨hf.f1, hf.f2, hf.f3, hf.f4, hf.f6⟩, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.holder, .third],
    operated := [.holder, .third],
    filedInHolderName := True,
    taxed := some .holder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C82Nu33
