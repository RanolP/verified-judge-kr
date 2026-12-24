import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2004-04-09 선고 2002두9254 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-04-09_2002두9254.md` (sha256 `5b84087a31b67da7…`).
문장 대장: `docs/cit67/ledger/2002두9254.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2002Du9254

namespace I1

/-!
## 쟁점 2002두9254-1 — 보정용

법원의 결론: 처분(과세)을 위법하다고 보았다
[s18] 원문: "원심의 위와 같은 인정 및 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: employee_embezzlement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "본사가 임명한 전임 대표이사" -/
  f1 : w.position = some .registeredRep
  /-- [s16] 원문: "그 차액 상당을 스위스은행 계좌로 몰래 송금하는 등의 방법으로 횡령한 사실" -/
  f2 : w.gain = some .misappropriated
  /-- [s16] 원문: "대표자에 대한 상여로 소득처분" -/
  f3 : w.disposed = some .bonus

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "실질적으로는 까르푸 그룹의 피용자의 지위에 있고" -/
  a1 : w.employeeInSubstance
  /-- [s17] 원문: "위 횡령행위를 추인하였다고 볼 수 없는 점" -/
  a2 : ¬ w.waived

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : EmployeeRetention w := by
  exact ⟨hf.f2, ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .registeredRep
    gain := some .misappropriated
    disposed := some .bonus
    employeeInSubstance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C2002Du9254
