import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1995-06-29 선고 94누13268 (개별공시지가결정처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-06-29_94누13268.md` (sha256 `14a7c4ccac2be26c…`).
문장 대장: `docs/admappeal27/ledger/94누13268.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C94Nu13268

namespace I1

/-!
## 쟁점 94누13268-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "이 사건 행정심판청구기간을 준수하지 못하였음에 정당한 사유가 있는지 여부를 가려 이 사건 소의 적법여부를 판단하였어야 함에도 이에 나아가지 아니하고"

**미증명** (court_undetermined): 처분일부터 180일이 지난 데 정당한 사유가 있는지를 원심이 가리지 않았다고 하여 파기환송했다. 특별한 사정이 없는 한 정당한 사유가 있다고 보아야 한다고 했으나 특별한 사정이 있는지는 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고가 1990.8.30. 이 사건 대지에 대한 1990.1.1. 기준 개별토지가격을 평방미터 당 금 220,000원으로 결정 및 공고한 사실" -/
  f1 : w.acted = some 19900830
  /-- [s7] 원문: "같은 해 11.19.경 경기도지사에게 행정심판을 청구하였으나" -/
  f2 : ∃ m : Nat, 1 ≤ m ∧ m ≤ 30 ∧ w.filed = some (19931100 + m)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.actedMonths = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ f, w.filed = some f ∧ PastActed w f := by
  obtain ⟨m, h1, h2, hm⟩ := hf.f2
  have key : ∀ x : Nat, x < 31 → 1 ≤ x → dayNum 19900830 + 180 + 10 < dayNum (19931100 + x) := by decide
  exact ⟨19931100 + m, hm, 19900830, hf.f1, Or.inl ⟨hf.f3, not_within_of w (key m (by omega) h1)⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acted := some 19900830
    filed := some 19931119 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩
  · rfl
  · exact ⟨19, by decide, by decide, rfl⟩
  · rfl

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C94Nu13268
