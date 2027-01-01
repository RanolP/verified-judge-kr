import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 울산지방법원 None 선고 2019구단1835 (산업재해사고 영구장해 손해배상)

원문: precedent-kr `일반행정/하급심/울산지방법원_0000-00-00_2019구단1835.md` (sha256 `598bb9043705d269…`).
문장 대장: `docs/admappeal27/ledger/2019구단1835.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2019GuDan1835

namespace I1

/-!
## 쟁점 2019구단1835-1 — hold-out(사후 검증)

법원의 결론: 심사청구도 취소소송도 기간을 지나 소가 부적법하다
[s20] 원문: "그때로부터 90일 이내에 행정심판을 청구하지도 않고 취소소송을 제기하지도 않았으므로, 그 후 2019. 8. 26.에야 제기된 이 사건 소는 제소기간을 경과하여 부적법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 2019. 7. 8. 이 사건 처분의 취소를 구하는 심사청구를 하였으나" -/
  f1 : w.filed = some 20190708
  /-- [s22] 원문: "이 사건 처분은 2018. 6. 5.경에 있었다고" -/
  f2 : ∃ a, w.acted = some a ∧ 20180501 ≤ a ∧ a ≤ 20180731
  /-- [s20] 원문: "원고는 늦어도 2018. 6. 14.경에는 이 사건 처분이 있음을 알았다고 할 것인데" -/
  f3 : ∃ n : Nat, n ≤ 16 ∧ w.known = some (.atLatest (20180614 + n))
  /-- [s19] 원문: "원고는 2019. 7. 8. 피고에게 심사청구를 하면서" -/
  f4 : w.iacReview = some true
  /-- [s10] 원문: "이 사건 처분의 취소를 구하는 심사청구" -/
  f5 : w.kind = some .revoke
  /-- [s19] 원문: "원고에게 장해등급결정통지서를 우편으로 발송한 사실" -/
  f6 : w.delivery = some .paper
  /-- [s20] 원문: "2019. 8. 26.에야 제기된 이 사건 소" -/
  f7 : w.suedOn = some 20190826

theorem holding (w : World) (hf : Findings w) : IacSuitPast w := by
  obtain ⟨n, hn, hk⟩ := hf.f3
  obtain ⟨a, ha', h1, h2⟩ := hf.f2
  have key : ∀ x : Nat, x < 17 → dayNum (20180614 + x) + 90 + 10 < dayNum 20190708 ∧
      dayNum (20180614 + x) + 90 + 10 < dayNum 20190826 := by decide
  have keyA : ∀ x : Nat, 20180501 ≤ x → x ≤ 20180731 → dayNum x + 180 + 10 < dayNum 20190708 := by
    intro x h1 h2
    have e : dayNum 20190708 = 2490718 := by decide
    rw [e]
    have hy : x / 10000 = 2018 := by omega
    have hq : (14 - x / 100 % 100) / 12 = 0 := by omega
    have hc : x / 100 / 100 = x / 10000 := by omega
    simp only [dayNum, hy, hq]
    omega
  refine ⟨hf.f4, ⟨20180614 + n, 20190708, 20190826, a, Or.inl (by simp [hk]), hf.f1, hf.f7, ha', by decide,
    not_within_of w (key n (by omega)).1, not_within_of w (keyA a h1 h2), not_within_of w (key n (by omega)).2⟩, ?_, ?_⟩
  · simp [NoPeriod, hf.f5]
  · simp [NotRunning, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20190708
    acted := some 20180605
    known := some (.atLatest 20180614)
    iacReview := some true
    kind := some .revoke
    delivery := some .paper
    suedOn := some 20190826 }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨20180605, rfl, by decide, by decide⟩, ⟨0, by decide, rfl⟩, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C2019GuDan1835
