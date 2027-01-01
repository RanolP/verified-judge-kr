import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2019-05-16 선고 2018두34848 (종합소득세부과처분의무효확인(무신고가산세 및 납부불성실가산세 부과처분의 당연무효 여부가 문제된 사건))

원문: precedent-kr `세무/대법원/대법원_2019-05-16_2018두34848.md` (sha256 `c59da60079ef385d…`).
문장 대장: `docs/nts47/ledger/2018두34848.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2018Du34848

namespace I1

/-!
## 쟁점 2018두34848-1 — 검증용(사후 검증)

법원의 결론: 위법
[s24] 원문: "이 사건 무신고가산세 부과처분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: wrongIncomeStillReturn
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "무신고가산세" -/
  f1 : w.kind = some .noReturn
  /-- [s24] 원문: "근로소득을 얻었음에도 자신이 직접 이 사건 병원을 운영하여 사업소득을 얻은 것처럼 법정신고기한 내에 이 사건 신고서를 제출하였더라도" -/
  f2 : w.filing = .timelyMisstated .incomeType

theorem holding (w : World) (hf : Findings w) : AtLeastUnlawful w := by
  intro h
  have b : NoReturnBreach w := by simpa only [Imposable, hf.f1] using h.1.1
  simp only [NoReturnBreach, hf.f2] at b

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    filing := .timelyMisstated .incomeType }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018두34848-2 — 검증용(사후 검증)

법원의 결론: 위법
[s32] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: ownNamePayment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "납부불성실가산세" -/
  f1 : w.kind = some .unpaid
  /-- [s10] 원문: "2011. 5. 31. 2010년 귀속 종합소득세 255,759,660원, 2012. 7. 2. 2011년 귀속 종합소득세 260,227,350원을 각 신고·납부하면서" -/
  f2 : w.payment = .periods [⟨313746970 - (36844222 + 92681642), 0, 255759660⟩, ⟨272348870 - (34108179 + 67699799), 0, 260227350⟩]
  /-- [s10] 원문: "원고는 자신의 이름으로 이 사건 병원의 사업자등록을 마친 후, 사업소득에 대한 종합소득세 명목으로 피고에게" -/
  f3 : w.taxPaidUnder = some .taxpayer

theorem holding (w : World) (hf : Findings w) : AtLeastUnlawful w := by
  intro h
  have b : UnpaidBreach w := by simpa only [Imposable, hf.f1] using h.1.1
  simp only [UnpaidBreach, hf.f2, hf.f3] at b
  obtain ⟨p, hp, hlt⟩ := b
  simp at hp
  rcases hp with rfl | rfl <;> exact absurd hlt (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .unpaid
    payment := .periods [⟨313746970 - (36844222 + 92681642), 0, 255759660⟩, ⟨272348870 - (34108179 + 67699799), 0, 260227350⟩]
    taxPaidUnder := some .taxpayer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.PenaltyKind.Cases.C2018Du34848
