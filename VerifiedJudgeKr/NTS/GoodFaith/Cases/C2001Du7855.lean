import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2003-09-05 선고 2001두7855 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-09-05_2001두7855.md` (sha256 `67a93ff1718a2502…`).
문장 대장: `docs/nts15/ledger/2001두7855.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2001Du7855

namespace I1

/-!
## 쟁점 2001두7855-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s17] 원문: "위와 같은 원심의 판단은 정당하고"

**미증명** (other): [순환-B] 등록신청 수리는 법리로 배제되지만 법인세·근로소득세 수납이 견해표명인지와 귀책사유는 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "사업자등록신청을 받아주고 법인세와 원천징수 근로소득세를 납부받았다" -/
  f1 : w.reliedActs = [.bizRegistration, .other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "공적 견해를 표명한 것으로 볼 수 없고" -/
  a1 : ¬ w.expressesView .other
  /-- [s16] 원문: "신뢰에 대한 귀책사유가 없다고 볼 수 없다" -/
  a2 : ¬ w.noFault

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.bizRegistration, .other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001두7855-2 — 보정용

법원의 결론: 원칙 위반이 아니다
[s20] 원문: "비과세관행이 성립하였다고 볼 수 없다고 판단한 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고들은 1999. 6. 8.부터 같은 해 7. 14.까지 사이에, 이 사건 회사의 수입으로 계상한 변리사업무 수입금액을 원고들의 사업수입으로 보아, 원고들에게 1994.분부터 1997.분까지의 종합소득세를 부과(이하 ‘이 사건 처분’이라 한다)" -/
  f1 : w.practiceGrounds = [.nonTaxation]

theorem holding (w : World) (hf : Findings w) : ¬ PracticeBreach w := by
  exact no_practice_of_omission w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.nonTaxation] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C2001Du7855
