import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1991-06-25 선고 90누8091 (초임호봉획정처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1991-06-25_90누8091.md` (sha256 `554339196bf2d1ce…`).
문장 대장: `docs/admappeal27/ledger/90누8091.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C90Nu8091

namespace I1

/-!
## 쟁점 90누8091-1 — 보정용

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s9] 원문: "위 심판청구 자체가 기간도과의 청구로서 부적법한 것인 이상"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1989. 12.말경에 이르러 피고에 대하여 위 초임 1호봉 획정처분에 대한 행정심판청구를 하였다는 사실" -/
  f1 : ∃ m : Nat, 1 ≤ m ∧ m ≤ 31 ∧ w.filed = some (19891200 + m)
  /-- [s9] 원문: "초임 1호봉으로 획정되었음을 통보받은 다음 상당기간 별다른 이의가 없다가 길게는 5년 5개월(원고 2의 경우), 짧게는 1년 5개월(원고 6의 경우)이 지난 1989. 12.말경" -/
  f2 : ∃ d : Nat, 1 ≤ d ∧ d ≤ 31 ∧ w.known = some (.actual (19880700 + d))
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.special = none

theorem holding (w : World) (hf : Findings w) : PastPeriod w := by
  obtain ⟨m, hm1, hm2, hm⟩ := hf.f1
  obtain ⟨d, hd1, hd2, hd⟩ := hf.f2
  have e1 : ∀ x : Nat, x < 32 → 1 ≤ x → 2479907 ≤ dayNum (19891200 + x) := by decide
  have e2 : ∀ x : Nat, x < 32 → dayNum (19880700 + x) ≤ 2479419 := by decide
  have g1 := e1 m (by omega) hm1
  have g2 := e2 d (by omega)
  have b1 : (19851001 : Nat) ≤ 19891200 + m := by omega
  have b2 : (19891200 + m : Nat) < 19960401 := by omega
  refine ⟨19891200 + m, Or.inl hm, Or.inl ⟨19880700 + d, 60, Or.inl ?_, baseDays_60 w hf.f3 b1 b2, not_within_of w (by omega)⟩⟩
  simp [hd]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19891231
    known := some (.actual 19880731) }

theorem consistent : Findings model := by
  exact ⟨⟨31, by decide, by decide, rfl⟩, ⟨31, by decide, by decide, rfl⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C90Nu8091
