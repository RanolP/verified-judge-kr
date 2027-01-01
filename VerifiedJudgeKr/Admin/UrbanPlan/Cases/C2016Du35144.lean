import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2017-07-11 선고 2016두35144 (토지수용재결취소)

원문: precedent-kr `일반행정/대법원/대법원_2017-07-11_2016두35144.md` (sha256 `d1f4e75fff61176e…`).
문장 대장: `docs/plan48/ledger/2016두35144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2016Du35144

namespace I1

/-!
## 쟁점 2016두35144-1 — 보정용

법원의 결론: 시행자 지정의 소유·동의 요건을 갖추지 못했다
[s24] 원문: "면적의 3분의 2 이상을 소유할 것이라는 요건을 충족하지 못하였으므로 이 사건 사업시행자 지정 처분이 위법하다고 판단한 것은 정당하다"

이 판결이 스스로 세운 법리로 증명함: judged_at_display
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "국토계획법령이 정한 사업시행자 지정을 위한 소유 요건" -/
  f1 : w.law = some .land
  /-- [s40] 원문: "국토계획법령이 정한 사업시행자 지정을 위한 소유 요건" -/
  f2 : w.applicant = some .priv
  /-- [s38] 원문: "참가인은 사업 대상 토지 면적의 59.1%를 소유하나" -/
  f3 : w.ownShare 20121018 = some (591, 1000)
  /-- [s20] 원문: "2012. 10. 18. 참가인을 사업시행자로 지정 고시하기로 하는 내부문서를 결재하였고, 같은 날 담당 공무원은 담양군 인터넷 홈페이지의 고시공고란에 이 사건 사업시행자 지정 처분의 내용을 고시하는 고시문안을 게재하였다" -/
  f4 : w.displayedOn = some 20121018

theorem holding (w : World) (hf : Findings w) : DesignationDefect w := by
  exact ⟨hf.f1, hf.f2, Or.inl ⟨_, 591, 1000, hf.f4, hf.f3, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    applicant := some .priv
    displayedOn := some 20121018
    ownShare := fun _ => some (591, 1000) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두35144-2 — 보정용

법원의 결론: 시행자 지정 처분이 당연무효다
[s46] 원문: "이 사건 사업시행자 지정 처분의 하자가 중대·명백하여 무효라고 판단한 것은 정당하다"

**미증명** (rule_gap): 순환: 흠이 중대하고 명백한지가 다툰 점이다. `¬ desigSpecial`(s40)과 `desigClear`(s42·s44)는 그 결론 자체라 전제로 받지 않았고, 명백성을 사실에서 끌어내는 규칙이 없다. 소유 비율 미달만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "국토계획법령이 정한 사업시행자 지정을 위한 소유 요건" -/
  f1 : w.law = some .land
  /-- [s40] 원문: "국토계획법령이 정한 사업시행자 지정을 위한 소유 요건" -/
  f2 : w.applicant = some .priv
  /-- [s38] 원문: "참가인은 사업 대상 토지 면적의 59.1%를 소유하나" -/
  f3 : w.ownShare 20121018 = some (591, 1000)
  /-- [s20] 원문: "2012. 10. 18. 참가인을 사업시행자로 지정 고시하기로 하는 내부문서를 결재하였고, 같은 날 담당 공무원은 담양군 인터넷 홈페이지의 고시공고란에 이 사건 사업시행자 지정 처분의 내용을 고시하는 고시문안을 게재하였다" -/
  f4 : w.displayedOn = some 20121018

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ DesignationReqMet w := by
  exact not_reqMet_of_defect w ⟨hf.f1, hf.f2, Or.inl ⟨_, 591, 1000, hf.f4, hf.f3, by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    applicant := some .priv
    displayedOn := some 20121018
    ownShare := fun _ => some (591, 1000) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016두35144-3 — 보정용

법원의 결론: 실시계획 인가가 당연무효다
[s53] 원문: "이 사건 사업시행자 지정 처분이 당연무효인 이상 후행처분인 참가인이 작성한 실시계획에 대한 2013. 3. 14.자 인가처분(이하 ‘이 사건 실시계획 인가처분’이라 한다)도 무효라고 할 것이므로"

**미증명** (rule_gap): 순환: 규칙은 `DesignationVoid`에서 `PlanVoid`를 끌어내지만, 지정의 당연무효를 세우려면 이 사건에서 다툰 중대·명백 판단(s40·s44)을 전제로 받아야 한다. 소유 비율 미달만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "국토계획법령이 정한 사업시행자 지정을 위한 소유 요건" -/
  f1 : w.law = some .land
  /-- [s40] 원문: "국토계획법령이 정한 사업시행자 지정을 위한 소유 요건" -/
  f2 : w.applicant = some .priv
  /-- [s38] 원문: "참가인은 사업 대상 토지 면적의 59.1%를 소유하나" -/
  f3 : w.ownShare 20121018 = some (591, 1000)
  /-- [s20] 원문: "2012. 10. 18. 참가인을 사업시행자로 지정 고시하기로 하는 내부문서를 결재하였고, 같은 날 담당 공무원은 담양군 인터넷 홈페이지의 고시공고란에 이 사건 사업시행자 지정 처분의 내용을 고시하는 고시문안을 게재하였다" -/
  f4 : w.displayedOn = some 20121018

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ DesignationReqMet w := by
  exact not_reqMet_of_defect w ⟨hf.f1, hf.f2, Or.inl ⟨_, 591, 1000, hf.f4, hf.f3, by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    applicant := some .priv
    displayedOn := some 20121018
    ownShare := fun _ => some (591, 1000) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2016두35144-4 — 보정용

법원의 결론: 실시계획 인가가 위법하다
[s64] 원문: "이 사건 실시계획은 국토계획법상 허용되지 않는 내용을 담고 있어 이를 인가한 이 사건 실시계획 인가처분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: third_party_build
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "국토계획법령이 정한 사업시행자 지정을 위한 소유 요건" -/
  f1 : w.law = some .land
  /-- [s40] 원문: "국토계획법령이 정한 사업시행자 지정을 위한 소유 요건" -/
  f2 : w.applicant = some .priv
  /-- [s63] 원문: "토목부대공사를 마친 후 일부 토지를 156억 원에 매각하여 사업비로 충당하고 그 부지 위에 건축공사비 283억 원이 들 것으로 예상되는 건축시설은 부지를 매수한 건설사가 조성한다는 내용이 포함되어 있는 사실" -/
  f3 : w.thirdPartyBuild = some true

theorem holding (w : World) (hf : Findings w) : PlanUnlawful w := by
  exact Or.inr (Or.inr ⟨hf.f1, Or.inl hf.f2, hf.f3⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    applicant := some .priv
    thirdPartyBuild := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2016두35144-5 — 보정용

법원의 결론: 수용할 수 없다
[s91] 원문: "이 사건 실시계획 인가처분이 당연무효임은 위에서 살펴본 바와 같으므로, 그에 기초한 이 사건 수용재결 역시 무효라고 할 것이다"

**미증명** (rule_gap): 순환: `TakingBarred`는 `PlanVoid`에서 나오지만, 그 뿌리인 시행자 지정의 중대·명백한 흠(s40·s44)이 이 사건에서 다툰 판단이라 전제로 받지 않았다. 소유 비율 미달만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "국토계획법령이 정한 사업시행자 지정을 위한 소유 요건" -/
  f1 : w.law = some .land
  /-- [s40] 원문: "국토계획법령이 정한 사업시행자 지정을 위한 소유 요건" -/
  f2 : w.applicant = some .priv
  /-- [s38] 원문: "참가인은 사업 대상 토지 면적의 59.1%를 소유하나" -/
  f3 : w.ownShare 20121018 = some (591, 1000)
  /-- [s20] 원문: "2012. 10. 18. 참가인을 사업시행자로 지정 고시하기로 하는 내부문서를 결재하였고, 같은 날 담당 공무원은 담양군 인터넷 홈페이지의 고시공고란에 이 사건 사업시행자 지정 처분의 내용을 고시하는 고시문안을 게재하였다" -/
  f4 : w.displayedOn = some 20121018

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ DesignationReqMet w := by
  exact not_reqMet_of_defect w ⟨hf.f1, hf.f2, Or.inl ⟨_, 591, 1000, hf.f4, hf.f3, by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    applicant := some .priv
    displayedOn := some 20121018
    ownShare := fun _ => some (591, 1000) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.Admin.UrbanPlan.Cases.C2016Du35144
