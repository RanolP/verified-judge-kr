import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1994-12-22 선고 93다60632 (공장 내에 통상의 기계를 설치·제작하는 도급계약에 민법 제668조 단서가 적용되는지 여부)

원문: precedent-kr `민사/대법원/대법원_1994-12-22_93다60632.md` (sha256 `ff4c813e46ec6701…`).
문장 대장: `docs/sale573/ledger/93다60632.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C93Da60632

namespace I1

/-!
## 쟁점 93다60632-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s18] 원문: "그 제척기간은 진행되지 아니하였다고 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: trial_run
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 압력여과기 4세트(이 뒤에서는 이 사건 기계라고 한다)의 제작, 설치에 관한 도급계약" -/
  f1 : w.basis = some .work
  /-- [s11] 원문: "이 사건 기계는 피고의 공장 내에 설치하는 통상의 기계로서 쉽게 분해하여 재조립할 수 있어" -/
  f2 : w.workKind = some .other
  /-- [s17] 원문: "이 사건에 있어서와 같이 수급인이 기계를 제작하여 도급인의 공장 내에 설치한 후 일정기간 동안의 시운전을 하여 성능검사가 끝난 때에 공사잔금을 지급받기로 하는 내용의 기계제작설치공사도급계약" -/
  f3 : w.trialAgreed = some true
  /-- [s18] 원문: "시운전결과 이 사건 기계가 계약에 정해진 성능을 발휘하지 못하여 같은 해 7.14.부터 계속하여 하자보수 및 시운전을 시도하였으나 끝내 그 문제점이 개선되지 아니하여" -/
  f4 : w.trialDone = some false

theorem holding (w : World) (hf : Findings w) : ¬ Lapsed w := by
  exact not_lapsed_of_notStarted w ⟨hf.f1, hf.f2, hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    workKind := some .other
    trialAgreed := some true
    trialDone := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C93Da60632
