import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1989-02-14 선고 88누1363 (주택개량권부여거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1989-02-14_88누1363.md` (sha256 `4fb1163c1650bbcb…`).
문장 대장: `docs/admappeal27/ledger/88누1363.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C88Nu1363

namespace I1

/-!
## 쟁점 88누1363-1 — 보정용

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s14] 원문: "행정심판청구는 적법한 기간내에 제기된 것임이 역수상 명백함"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그해 8.13.에 이르러서야 행정심판청구를 제기하였으므로" -/
  f1 : w.filed = some 19860813
  /-- [s12] 원문: "심판청구기간을 알리지 않고 있고" -/
  f2 : w.notice = some .missing
  /-- [s12] 원문: "피고가 원고에게 이 사건 거부처분을 고지한" -/
  f3 : w.thirdParty = some false
  /-- [s8] 원문: "원고는 1986.3.15. 피고로부터 이 사건 거부처분을 고지받았음" -/
  f4 : w.acted = some 19860315
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.actedMonths = none

theorem holding (w : World) (hf : Findings w) : Timely w := by
  exact timely_of_unnotified w (Or.inl hf.f1) ⟨hf.f2, hf.f3⟩ (Or.inl ⟨19860315, hf.f4, Or.inl ⟨hf.f5, within_of w (by decide)⟩⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19860813
    notice := some .missing
    thirdParty := some false
    acted := some 19860315 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C88Nu1363
