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

**미증명** (no_facts): 심판청구가 처분의 취소를 구하는 것인지(기간의 제한이 없는 무효등확인심판 등이 아닌지)를 말하는 구절이 없다. s9는 "위 초임 1호봉 획정처분에 대한 행정심판청구"라고만 했고, 취소를 구한다는 말은 그 뒤의 항고소송에만 있다. 기간의 제한이 있는 심판임을 조건으로 두고 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1989. 12.말경에 이르러 피고에 대하여 위 초임 1호봉 획정처분에 대한 행정심판청구를 하였다는 사실" -/
  f1 : ∃ f, w.filed = some f ∧ ((19891201 ≤ f ∧ f ≤ 19891231) ∨ (19900101 ≤ f ∧ f ≤ 19900131))
  /-- [s9] 원문: "초임 1호봉으로 획정되었음을 통보받은 다음 상당기간 별다른 이의가 없다가 길게는 5년 5개월(원고 2의 경우), 짧게는 1년 5개월(원고 6의 경우)이 지난 1989. 12.말경" -/
  f2 : ∃ d, w.known = some (.actual d) ∧ 19880601 ≤ d ∧ d ≤ 19880831
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.special = none
  /-- [s9] 원문: "원고들은 각 그 임용일자에 피고로부터 기능직공무원으로 임용받음에 있어 초임 1호봉으로 획정되었음을 통보받은" -/
  f4 : w.delivery ≠ some .notSent

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ NoPeriod w → PastPeriod w := by
  intro h1
  have hpast : ∃ f, FiledOn w f ∧ (PastKnown w f ∨ PastActed w f) := by
    obtain ⟨f, hff, hf'⟩ := hf.f1
    obtain ⟨d, hd, hd1, hd2⟩ := hf.f2
    have key : ∀ x y : Nat, 19880601 ≤ x → x ≤ 19880831 →
        ((19891201 ≤ y ∧ y ≤ 19891231) ∨ (19900101 ≤ y ∧ y ≤ 19900131)) →
        19851001 ≤ y ∧ y < 19960401 ∧ dayNum x + 60 + 10 < dayNum y := by
      intro x y h1 h2 h3
      have a1 : x / 10000 = 1988 := by omega
      have a2 : x / 100 = 198806 ∨ x / 100 = 198807 ∨ x / 100 = 198808 := by omega
      have b2 : (y / 100 = 198912 ∧ y / 10000 = 1989) ∨ (y / 100 = 199001 ∧ y / 10000 = 1990) := by omega
      refine ⟨by omega, by omega, ?_⟩
      rcases a2 with a2 | a2 | a2 <;> rcases b2 with ⟨b2, b1⟩ | ⟨b2, b1⟩ <;>
        simp only [dayNum, a1, a2, b1, b2] <;> omega
    obtain ⟨k1, k2, k3⟩ := key d f hd1 hd2 hf'
    exact ⟨f, Or.inl hff, Or.inl ⟨d, 60, Or.inl (by simp [hd]), baseDays_60 w hf.f3 k1 k2, not_within_of w k3⟩⟩
  exact ⟨hpast, h1, not_notRunning_of_sent w hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19891215
    known := some (.actual 19880715)
    delivery := some .paper }

theorem consistent : Findings model := by
  exact ⟨⟨19891215, rfl, by decide⟩, ⟨19880715, rfl, by decide, by decide⟩, rfl, by simp [model]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C90Nu8091
