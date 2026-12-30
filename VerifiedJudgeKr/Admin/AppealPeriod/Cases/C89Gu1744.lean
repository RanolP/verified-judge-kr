import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 서울고등법원 1990-02-28 선고 89구1744 (개별화물운송사업면허조건변경)

원문: precedent-kr `일반행정/하급심/서울고등법원_1990-02-28_89구1744.md` (sha256 `e18b8a7b082d974b…`).
문장 대장: `docs/admappeal27/ledger/89구1744.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C89Gu1744

namespace I1

/-!
## 쟁점 89구1744-1 — hold-out(사후 검증)

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s16] 원문: "원고는 위 처분에 대하여는 적법한 전심절차를 거친 것이라고 할 것인데"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "같은 해 10.28. 행정심판을 제기하여" -/
  f1 : w.filed = some 19881028
  /-- [s16] 원문: "피고는 위 면허처분시 심판청구기간을 알리지 않았음을 자인하고 있다" -/
  f2 : w.notice = some .missing
  /-- [s19] 원문: "피고가 원고에 대하여 운송사업면허를 함에 있어" -/
  f3 : w.thirdParty = some false
  /-- [s14] 원문: "피고가 1988.7.5. 기존지입차량을 확보할 것등을 조건으로 정한 개별면허 처분" -/
  f4 : w.acted = some 19880705
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.actedMonths = none

theorem holding (w : World) (hf : Findings w) : Timely w := by
  exact timely_of_unnotified w (Or.inl hf.f1) ⟨hf.f2, hf.f3⟩ (Or.inl ⟨19880705, hf.f4, Or.inl ⟨hf.f5, within_of w (by decide)⟩⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19881028
    notice := some .missing
    thirdParty := some false
    acted := some 19880705 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C89Gu1744
