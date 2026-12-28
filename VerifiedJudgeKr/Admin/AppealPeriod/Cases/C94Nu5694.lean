import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1995-08-22 선고 94누5694 (관리처분계획인가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-08-22_94누5694.md` (sha256 `9dace6a7a158837b…`).
문장 대장: `docs/admappeal27/ledger/94누5694.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C94Nu5694

namespace I1

/-!
## 쟁점 94누5694-1 — 보정용

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s27] 원문: "원고들의 행정심판청구는 청구기간을 지나 제기된 것으로서 부적법하고"

**미증명** (no_facts): 심판청구가 처분의 취소를 구하는 것인지(기간의 제한이 없는 무효등확인심판 등이 아닌지)를 말하는 구절이 없다. s27은 "이 사건 처분에 대한 행정심판"이 60일 안에 제기되어야 한다고 했을 뿐이고, 이 말을 전제로 받으면 기간의 제한이 있다는 법원의 판단을 받는 것이 되어 쓰지 않았다. 기간의 제한이 있는 심판임을 조건으로 두고 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "원고들이 행정심판을 제기한 것은 그로 부터 60일이 경과하였음이 명백한 1992.2.20.임을 알 수 있으므로" -/
  f1 : w.filed = some 19920220
  /-- [s27] 원문: "고시가 효력을 발생하는 날인 고시가 있은 후 5일이 경과한 날에 이 사건 처분이 있음을 알았다고 보아야 할 것이고, 따라서 이 사건 처분에 대한 행정심판은 그날로 부터 60일 이내에 제기하여야 할 것이라고 전제한 후, 이 사건에서 관리처분계획의 인가고시는 1991.9.2.에 있었고" -/
  f2 : w.known = some (.general 19910908)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.special = none
  /-- [s18] 원문: "피고는 이 사건 관리처분계획을 인가하여 이를 관보에 고시하면서" -/
  f4 : w.delivery ≠ some .notSent

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ NoPeriod w → PastPeriod w := by
  intro h1
  have hpast : ∃ f, FiledOn w f ∧ (PastKnown w f ∨ PastActed w f) := by
    refine ⟨19920220, Or.inl hf.f1, Or.inl ⟨19910908, 60, Or.inl ?_, baseDays_60 w hf.f3 (by decide) (by decide), not_within_of w (by decide)⟩⟩
    simp [hf.f2]
  exact ⟨hpast, h1, not_notRunning_of_sent w hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19920220
    known := some (.general 19910908)
    delivery := some .publicNotice }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C94Nu5694
