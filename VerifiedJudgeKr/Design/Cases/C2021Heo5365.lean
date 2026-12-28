import VerifiedJudgeKr.Design.Rules

/-!
# 특허법원 2022-06-10 선고 2021허5365 (권리범위확인(디))

원문: precedent-kr `특허/하급심/특허법원_2022-06-10_2021허5365.md` (sha256 `e430dce05a13fa34…`).
문장 대장: `docs/design33/ledger/2021허5365.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2021Heo5365

namespace I1

/-!
## 쟁점 2021허5365-1 — hold-out(사후 검증)

법원의 결론: 권리범위확인심판의 확인의 이익이 없다
[s71] 원문: "피고들의 이 사건 적극적 권리범위확인심판 청구는 확인의 이익이 없다고 할 것이다"

**미증명** (vocab_gap): 순환: 원고가 확인대상디자인을 실시하지 않는다는 것(practises = false)은 확인대상디자인과 원고의 실시 디자인이 동일하지 않다는, 다툰 평가(s64, s67, s68)의 결과다. 이를 사실로 받아야만 선다. 다투지 않은 것은 원고가 실제 실시하는 디자인의 모습(s63)뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "적극적 권리범위확인심판을 청구하였다" -/
  f1 : w.scopeKind = some .positive

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scopeKind := some .positive }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021허5365-2 — hold-out(사후 검증)

법원의 결론: 확인대상디자인이 등록디자인의 권리범위에 속하지 않는다
[s107] 원문: "확인대상디자인은 이 사건 등록디자인과 대비할 것도 없이 이 사건 등록디자인의 권리범위에 속하지 아니한다"

**미증명** (vocab_gap): 순환: 피고들이 다툰 구매자들의 상관습상 비밀유지의무가 없다는 판단(s90, s100), 곧 공지성을 받아야만 선다. 구매자인 보호필름 제조업체가 동종업자라는 말도 없다. 출원 전 판매와 예외 주장 없음만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2019. 4. 12./ 2019. 7. 5." -/
  f1 : w.filed = some 20190412
  /-- [s74] 원문: "이 사건 등록디자인의 출원 전에 소외 1 회사가 선행디자인 1 내지 4가 실시된 제품을보호필름 제조업체들에게 판매하였음은 앞서 본 바와 같고" -/
  f2 : w.priorBeforeFiling = some true
  /-- [s106] 원문: "공지, 공연실시된" -/
  f3 : w.channel = some .known
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.priority = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.graceInvoked = none
  /-- [s27] 원문: "적극적 권리범위확인심판을 청구하였다" -/
  f6 : w.scopeKind = some .positive

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s74] 원문: "소외 1 회사가 보호필름 제조업체들에게 판매한 제품의 디자인이 이 사건 확인대상디자인과 동일성이 인정된다는 점에 대해서는 당사자 사이에 다툼이 없다" -/
  a1 : w.targetFromPrior

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : BeforeFiling w ∧ ChannelCounts w ∧ ¬ FreeUseBarred w := by
  refine ⟨?_, ?_, not_grace_of_not_raised w hf.f5⟩
  · simp [BeforeFiling, hf.f2, hf.f4]
  · simp only [ChannelCounts, hf.f3]
    exact Or.inr (Or.inl (Or.inl ⟨_, hf.f1, by decide⟩))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20190412
    priorBeforeFiling := some true
    channel := some .known
    scopeKind := some .positive
    targetFromPrior := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C2021Heo5365
