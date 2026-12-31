import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2020-12-10 선고 2019두58896 (양도소득세부과처분취소[명의위장 사실만으로 부정무신고가산세와 부정과소신고가산세의 요건인 ‘부정행위’에 해당하는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2020-12-10_2019두58896.md` (sha256 `a19e6dd85a24c892…`).
문장 대장: `docs/nts47/ledger/2019두58896.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2019Du58896

namespace I1

/-!
## 쟁점 2019두58896-1 — 검증용(사후 검증)

법원의 결론: 위법
[s20] 원문: "부정무신고가산세 부과처분 및 부정과소신고가산세 부과처분 부분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: purposeAndAct
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2010년 및 2014년 귀속 각 양도소득세의 경우 부정무신고가산세를" -/
  f1 : w.kind = some .noReturn
  /-- [s8] 원문: "5필지 토지를 소외인 명의로 취득하였다가" -/
  f2 : w.nomineeUse = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "양도소득세까지 포탈하려는 목적에서 비롯되었다고 볼 만한 사정은 발견되지 않는다" -/
  a1 : ¬ w.evasionPurposeShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ HeavyLawful w := by
  intro h
  exact ha.a1 h.2.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    nomineeUse := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019두58896-2 — 검증용(사후 검증)

법원의 결론: 위법
[s20] 원문: "부정무신고가산세 부과처분 및 부정과소신고가산세 부과처분 부분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: purposeAndAct
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2011년 귀속 양도소득세의 경우 부정과소신고가산세를" -/
  f1 : w.kind = some .underReport
  /-- [s8] 원문: "5필지 토지를 소외인 명의로 취득하였다가" -/
  f2 : w.nomineeUse = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "양도소득세까지 포탈하려는 목적에서 비롯되었다고 볼 만한 사정은 발견되지 않는다" -/
  a1 : ¬ w.evasionPurposeShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ HeavyLawful w := by
  intro h
  exact ha.a1 h.2.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    nomineeUse := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2019두58896-3 — 검증용(사후 검증)

법원의 결론: 적법
[s36] 원문: "기납부세액이 아니라고 본 원심의 결론은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "부정무신고가산세" -/
  f1 : w.kind = some .noReturn
  /-- [s8] 원문: "5필지 토지를 소외인 명의로 취득하였다가" -/
  f2 : w.nomineeUse = some true
  /-- [s9] 원문: "소외인 명의로 2010년, 2011년 및 2014년 귀속 양도소득세를 신고·납부하였다" -/
  f3 : w.taxPaidUnder = some .nominee
  /-- [s14] 원문: "2016. 6. 8. 2010년 및 2014년 귀속 각 양도소득세의 경우 부정무신고가산세를" -/
  f4 : w.assessedOn = some 20160608

theorem holding (w : World) (hf : Findings w) : NomineePaymentExcluded w := by
  exact ⟨hf.f3, 20160608, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    nomineeUse := some true
    taxPaidUnder := some .nominee
    assessedOn := some 20160608 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.PenaltyKind.Cases.C2019Du58896
