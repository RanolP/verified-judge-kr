import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1989-02-28 선고 88누4379 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-02-28_88누4379.md` (sha256 `451b2e12f37c9018…`).
문장 대장: `docs/nts55/ledger/88누4379.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C88Nu4379

namespace I1

/-!
## 쟁점 88누4379-1 — hold-out(사후 검증)

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s24] 원문: "이 사건 소는 적법한 심판청구를 거치지 아니하고 제기된 부적법한 소로서 각하되어야 한다고 판시한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: appended_notice, deemed_review, late_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "원고가 1986.12.11. 이 사건 과세처분에 대한 심사청구를 하여 국세청장으로부터" -/
  f1 : w.tax = .national
  /-- [s24] 원문: "원고가 1986.12.11. 이 사건 과세처분에 대한 심사청구를 하여" -/
  f2 : (w.claim .review).made = true
  /-- [s24] 원문: "원고가 1986.12.11. 이 사건 과세처분에 대한 심사청구를 하여" -/
  f3 : (w.claim .review).filed = some 19861211
  /-- [s24] 원문: "1987.1.9. 심사청구가 기각되었으나" -/
  f4 : (w.claim .review).decided = some 19870109
  /-- [s24] 원문: "같은 해 2.20.에 비로소 그 결정서를 송달받고" -/
  f5 : (w.claim .review).notice = some 19870220
  /-- [s24] 원문: "같은 해 4.17.에 국세심판소장에게 심판청구를 한 사실" -/
  f6 : (w.claim .tribunal).made = true
  /-- [s24] 원문: "같은 해 4.17.에 국세심판소장에게 심판청구를 한 사실" -/
  f7 : (w.claim .tribunal).filed = some 19870417
  /-- [s24] 원문: "위 심사청구가 그 결정기간이 경과함으로써 기각된 것으로 보는 같은 해 2.10." -/
  f8 : (w.claim .review).correction = some 0
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.holidays = none

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  refine unlawful_of_notExhausted w (notExhausted_of_late w .tribunal hf.f1 hf.f6
    ⟨19870209, 19870417, hf.f7, .deemed .review 19870209 (by simp [prev, hf.f2])
      ⟨by decide, 19861211, 0, hf.f3, hf.f8, ?_, Or.inr ⟨19870220, hf.f5, by decide⟩⟩, ?_⟩)
  · simp only [deemedEnd, World.hol, hf.f9]
    decide
  · simp only [ClaimWithin, World.hol, hf.f9]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .review => { made := true, filed := some 19861211, correction := some 0, decided := some 19870109, notice := some 19870220 }
      | .tribunal => { made := true, filed := some 19870417 }
      | _ => {} }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C88Nu4379
