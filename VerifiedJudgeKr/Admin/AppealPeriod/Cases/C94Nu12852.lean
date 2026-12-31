import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1995-11-10 선고 94누12852 (택지개발예정지구지정처분무효확인)

원문: precedent-kr `일반행정/대법원/대법원_1995-11-10_94누12852.md` (sha256 `f5803e4e3ac10b9c…`).
문장 대장: `docs/admappeal27/ledger/94누12852.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C94Nu12852

namespace I1

/-!
## 쟁점 94누12852-1 — 보정용

법원의 결론: 그 서면은 행정심판청구다
[s12] 원문: "위 진정서는 피고의 이 사건 변경지정처분 및 승인처분에 대한 행정심판청구로 보는 것이 옳다 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "같은 달 16. 인천직할시장에게 진정서를 제출하였는데" -/
  f1 : w.docOn = some 19930416
  /-- [s12] 원문: "택지개발예정지구에서 제외하여 달라는 취지의 진정이유가 기재되어 있고" -/
  f2 : w.docAsksReview = some true
  /-- [s12] 원문: "인천직할시장에게 진정서를 제출하였는데" -/
  f3 : w.docOffice = some .otherAgency

theorem holding (w : World) (hf : Findings w) : DocIsAppeal w := by
  exact Or.inr ⟨hf.f2, hf.f3, _, hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docOn := some 19930416
    docAsksReview := some true
    docOffice := some .otherAgency }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94누12852-2 — 보정용

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s17] 원문: "행정심판의 청구기간이 위 처분이 있음을 안 날로부터 60일이라고 본 원심의 견해는 옳고"

**미증명** (other): 순환: 다툰 점이 택지개발촉진법 제27조의 특칙 기간이 아니라 행정심판법의 60일이 적용되는가인데, w.special = none을 전제로 두면 그 결론을 그대로 받는 것이 된다. 어느 처분에 특칙이 적용되는지를 가르는 규칙이 없고, 안 날도 "1993. 4.경"으로만 적혀 있으며, 진정서를 청구로 보는 규칙도 모자란다(쟁점 1).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "같은 달 16. 인천직할시장에게 진정서를 제출하였는데" -/
  f1 : w.docOn = some 19930416
  /-- [s20] 원문: "이 사건 변경지정 및 승인처분일인 1992.12.28." -/
  f2 : w.acted = some 19921228

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ f, w.docOn = some f ∧ ∃ a, w.acted = some a ∧ Within w 180 a f := by
  exact ⟨19930416, hf.f1, 19921228, hf.f2, within_of w (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docOn := some 19930416
    acted := some 19921228 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.AppealPeriod.Cases.C94Nu12852
