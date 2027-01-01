import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2017-11-23 선고 2015다1017 (저작권으로인한채무부존재확인ㆍ저작권으로인한채무부존재확인ㆍ저작권으로인한채무부존재확인ㆍ손해배상(기)(컴퓨터 프로그램의 영구적 복제권 및 일시적 복제권 침해 여부가 쟁점인 사건))

원문: precedent-kr `민사/대법원/대법원_2017-11-23_2015다1017_1024_1031_1048.md` (sha256 `10afa3df1ce77a4f…`).
문장 대장: `docs/copyright/ledger/2015다1017.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2015Da1017

namespace I1

/-!
## 쟁점 2015다1017-1 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s25] 원문: "복제권을 침해하였다고 볼 수는 없다"

이 판결이 스스로 세운 법리로 증명함: terms_breach
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이 사건 약관에 동의하여 사용할 수 있게 된 오픈캡처 유료버전을 업무용으로 사용하였다" -/
  f1 : w.usedBeyondUseTerms

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "이러한 복제가 피고의 허락하에 이루어진 것으로 볼 수 있는 이상" -/
  a1 : w.copyMadeWithHolderPermission

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ReproductionRightNotInfringed w := by
  exact .termsBreachOnly ha.a1 hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedBeyondUseTerms := True
    copyMadeWithHolderPermission := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015다1017-2 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s37] 원문: "일시적 복제권을 침해하였다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: temporary_copy
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "컴퓨터프로그램의 일부가 사용자 컴퓨터의 주기억장치인 램(RAM)의 일정 공간에 일시적으로 저장됨으로써 일시적 복제가 이루어지지만, 이는 통상적인 컴퓨터프로그램의 작동과정의 일부" -/
  f1 : w.ramCopyInNormalRun

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "독립한 경제적 가치를 가진다고 하기 어렵다" -/
  a1 : ¬ w.ramCopyHasOwnEconomicValue
  /-- [s35] 원문: "피고의 허락하에 오픈캡처 유료버전이 원고들 직원들의 컴퓨터 하드디스크 드라이브(HDD)에 복제된 이상" -/
  a2 : w.copyMadeWithHolderPermission

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ReproductionRightNotInfringed w := by
  exact .temporaryCopy hf.f1 ha.a1 ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ramCopyInNormalRun := True
    ramCopyHasOwnEconomicValue := False
    copyMadeWithHolderPermission := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2015Da1017
